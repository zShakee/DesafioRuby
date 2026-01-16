class Curso
    attr_reader :alunos, :cod_curso, :cr_medio

    def initialize(cod_curso)
        @cod_curso = cod_curso
        @cr_medio = 0.0
        @alunos = []
    end

    def adicionar_aluno(aluno)
        @alunos << aluno unless @alunos.include?(aluno)
    end

    def calcular_cr_medio
        return @cr_medio = 0.0 if @alunos.empty?
        soma = @alunos.sum { |aluno| aluno.cr }
        @cr_medio = soma/@alunos.size
    end


end