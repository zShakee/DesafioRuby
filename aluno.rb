class Aluno
    attr_reader :mat, :curso, :historico, :cr
    def initialize(mat, curso)
        @mat = mat
        @curso = curso
        @historico = []
        @cr = 0.0
    end

    def adicionar_registro(registro)
        @historico << registro
    end

    def calcular_cr
        return @cr = 0.0 if @historico.empty? 
        notaPonderada = @historico.sum {|registro| registro.nota * registro.disciplina.carga_horaria}
        cargaTotal = @historico.sum{|registro| registro.disciplina.carga_horaria}

        @cr = cargaTotal > 0 ? notaPonderada/cargaTotal : 0.0
    end
end