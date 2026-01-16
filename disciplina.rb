class Disciplina
    attr_reader :cod_disciplina, :carga_horaria

    def initialize(cod_disciplina, carga_horaria)
        @cod_disciplina = cod_disciplina
        @carga_horaria = carga_horaria
    end
    
end