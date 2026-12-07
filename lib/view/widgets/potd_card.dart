import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../view_model/providers/potd_provider.dart';
import '../../view_model/providers/auth_provider.dart';
import '../../view_model/providers/study_provider.dart';
import 'option_tile.dart';

class POTDCard extends StatelessWidget {
  const POTDCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Selector<POTDProvider, ({bool isLoading, bool hasData})>(
      selector: (_, provider) => (
        isLoading: provider.isLoading,
        hasData: provider.currentPOTD != null,
      ),
      builder: (context, data, _) {
        if (!data.hasData) {
          if (data.isLoading) {
            return const _LoadingPlaceholder();
          }
          return const SizedBox.shrink();
        }

        return const _POTDContent();
      },
    );
  }
}

class _POTDContent extends StatelessWidget {
  const _POTDContent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final potd = context.read<POTDProvider>().currentPOTD!;
    final userId = context.select<AuthProvider, String>((auth) => auth.user?.id ?? '');
    
    // Find subject name once
    final subjectLabel = context.select<StudyProvider, String>((study) {
      if (potd.subjectId == null) return "DAILY CHALLENGE";
      final subject = study.subjects.where((s) => s.id == potd.subjectId).firstOrNull;
      return subject?.name.toUpperCase() ?? "DAILY CHALLENGE";
    });

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFFFE5D0),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            subjectLabel,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: Color(0xFF914C00),
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 16),
          
          Text(
            potd.question,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 24),

          // Options - Granular updates
          ...['A', 'B', 'C', 'D'].map((opt) => _POTDOption(optionKey: opt)).toList(),

          const SizedBox(height: 16),

          // Submit Button Section
          const _SubmitButtonSection(),
          
          // Result Section
          const _ResultSection(),
        ],
      ),
    );
  }
}

class _POTDOption extends StatelessWidget {
  final String optionKey;
  const _POTDOption({Key? key, required this.optionKey}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Selector<POTDProvider, ({bool isSelected, bool isCorrect, bool isWrong, String text})>(
      selector: (_, provider) {
        final potd = provider.currentPOTD!;
        final text = optionKey == 'A' ? potd.optionA : 
                     optionKey == 'B' ? potd.optionB : 
                     optionKey == 'C' ? potd.optionC : potd.optionD;
                     
        return (
          isSelected: provider.selectedOption == optionKey,
          isCorrect: provider.isSubmitted && potd.correctAnswer == optionKey,
          isWrong: provider.isSubmitted && provider.selectedOption == optionKey && potd.correctAnswer != optionKey,
          text: text,
        );
      },
      builder: (context, state, _) {
        return OptionTile(
          label: optionKey,
          text: state.text,
          isSelected: state.isSelected,
          isCorrect: state.isCorrect,
          isWrong: state.isWrong,
          onTap: () => context.read<POTDProvider>().selectOption(optionKey),
        );
      },
    );
  }
}

class _SubmitButtonSection extends StatelessWidget {
  const _SubmitButtonSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Selector<POTDProvider, ({bool canSubmit, bool isSubmitted, bool isLoading})>(
      selector: (_, provider) => (
        canSubmit: provider.selectedOption != null && !provider.isSubmitted && !provider.isLoading,
        isSubmitted: provider.isSubmitted,
        isLoading: provider.isLoading,
      ),
      builder: (context, state, _) {
        return SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: state.canSubmit
                ? () {
                    final userId = context.read<AuthProvider>().user?.id ?? '';
                    context.read<POTDProvider>().submitAnswer(userId);
                  }
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF914C00),
              foregroundColor: Colors.white,
              disabledBackgroundColor: Colors.grey.shade400,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              elevation: 0,
            ),
            child: state.isLoading && !state.isSubmitted
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : Text(
                    state.isSubmitted ? 'Submitted' : 'Submit Answer',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
          ),
        );
      },
    );
  }
}

class _ResultSection extends StatelessWidget {
  const _ResultSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Selector<POTDProvider, ({bool isSubmitted, bool isCorrect, String correctAnswer})>(
      selector: (_, provider) => (
        isSubmitted: provider.isSubmitted,
        isCorrect: provider.isCorrect,
        correctAnswer: provider.currentPOTD?.correctAnswer ?? '',
      ),
      builder: (context, state, _) {
        if (!state.isSubmitted) return const SizedBox.shrink();

        return Padding(
          padding: const EdgeInsets.only(top: 16.0),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: state.isCorrect ? Colors.green.shade100 : Colors.red.shade100,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: state.isCorrect ? Colors.green.shade300 : Colors.red.shade300,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  state.isCorrect ? Icons.check_circle : Icons.error,
                  color: state.isCorrect ? Colors.green.shade700 : Colors.red.shade700,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    state.isCorrect 
                        ? "Correct! You've mastered today's challenge." 
                        : "That's not quite it. The correct answer was ${state.correctAnswer}. Try again tomorrow!",
                    style: TextStyle(
                      color: state.isCorrect ? Colors.green.shade900 : Colors.red.shade900,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _LoadingPlaceholder extends StatelessWidget {
  const _LoadingPlaceholder({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      height: 200,
      decoration: BoxDecoration(
        color: const Color(0xFFFFE5D0),
        borderRadius: BorderRadius.circular(30),
      ),
      child: const Center(
        child: CircularProgressIndicator(
          color: Color(0xFF914C00),
        ),
      ),
    );
  }
}
