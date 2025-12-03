abstract class Agendamento {
  void calculaDuracaoConsulta();
  void verificaDisponibilidade();
}

class Medico implements Agendamento {
  @override
  void calculaDuracaoConsulta() {
    print("A duração padrão da consulta é de 30 minutos.");
  }

  @override
  void verificaDisponibilidade() {
    print("Verificada com base em um calendário de agendamentos previamente existentes.");
  }
}

class Dentista implements Agendamento {
  @override
  void calculaDuracaoConsulta() {
    print("A duração padrão da consulta é de 45 minutos.");
  }

  @override
  void verificaDisponibilidade() {
    print("Intervalo de 15 minutos entre consultas.");
  }
}

class GerenciadorDeAgendamentos {
  List<Agendamento> listaDeAgendamentos = [];

  void adicionarProfissionais(Agendamento profissional) {
    listaDeAgendamentos.add(profissional);
  }

  void mostrarAgendamentos() {
    for (Agendamento agendamento in listaDeAgendamentos) {
      agendamento.calculaDuracaoConsulta();
      agendamento.verificaDisponibilidade();
    }
  }
}