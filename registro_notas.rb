class RegistroNota
    attr_reader :aluno, :disciplina, :semestre, :nota
    def initialize(aluno, disciplina, semestre, nota)
        @aluno = aluno
        @disciplina = disciplina
        @semestre = semestre
        @nota = nota
    end
end