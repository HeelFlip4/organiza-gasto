import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Usando NumberFormat para formatar a moeda
    final currencyFormatter = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');
    
    // Cores baseadas no tema atual
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: ListView( // Usando ListView para ser rolável
          padding: const EdgeInsets.all(16.0),
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Control Cash',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add, size: 20),
                  label: const Text('Nova Transação'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colors.primary,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Cards de Resumo
            Row(
              children: [
                Expanded(child: _buildSummaryCard(
                  context,
                  title: 'Receitas',
                  value: 0.00,
                  formatter: currencyFormatter,
                  color: colors.primaryContainer,
                  icon: Icons.arrow_upward,
                )),
                const SizedBox(width: 16),
                Expanded(child: _buildSummaryCard(
                  context,
                  title: 'Despesas',
                  value: 0.00,
                  formatter: currencyFormatter,
                  color: colors.error,
                  icon: Icons.arrow_downward,
                )),
              ],
            ),
            const SizedBox(height: 16),

            // Card de Saldo
            _buildBalanceCard(context, value: 0.00, formatter: currencyFormatter),
            const SizedBox(height: 24),

            // Seção Transações Recentes
            Text('Transações Recentes', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Theme.of(context).cardTheme.color,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Column(
                  children: [
                    Text('Nenhuma transação encontrada', style: TextStyle(fontSize: 16)),
                    SizedBox(height: 4),
                    Text('Adicione uma nova transação para começar', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget helper para os cards menores
  Widget _buildSummaryCard(BuildContext context, {
    required String title,
    required double value,
    required NumberFormat formatter,
    required Color color,
    required IconData icon,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                Icon(icon, color: color, size: 18),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              formatter.format(value),
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color),
            ),
            const Text('setembro 2025', style: TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  // Widget helper para o card de saldo
  Widget _buildBalanceCard(BuildContext context, {
    required double value,
    required NumberFormat formatter,
  }) {
    bool isPositive = value >= 0;
    final colors = Theme.of(context).colorScheme;

    return Card(
       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Saldo', style: Theme.of(context).textTheme.titleMedium),
                  Icon(Icons.account_balance_wallet_outlined, color: colors.onBackground),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                formatter.format(value),
                style: TextStyle(
                  fontSize: 22, 
                  fontWeight: FontWeight.bold, 
                  color: isPositive ? colors.primaryContainer : colors.error,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isPositive ? colors.primaryContainer.withOpacity(0.2) : colors.error.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  isPositive ? 'Positivo' : 'Negativo',
                  style: TextStyle(
                    color: isPositive ? colors.primaryContainer : colors.error, 
                    fontWeight: FontWeight.bold,
                    fontSize: 12
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}