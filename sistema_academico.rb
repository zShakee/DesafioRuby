require_relative 'aluno'
require_relative 'curso'
require_relative 'disciplina'
require_relative 'registro_notas'


class SistemaAcademico
    attr_reader :alunos, :cursos, :disciplinas

    def initialize()
        @alunos = {}
        @cursos = {}
        @disciplinas = {}
    end


    def processar_arquivo()
        primeira = true

        File.foreach("notas.csv") do |linha|
            
            if primeira
                primeira = false
                next
            end

            mat, cod_disciplina, cod_curso, nota, carga_horaria, semestre = linha.chomp.split(",")
            nota = nota.to_f
            carga_horaria = carga_horaria.to_i

            curso = @cursos[cod_curso] ||= Curso.new(cod_curso)
            aluno = @alunos[mat] ||= Aluno.new(mat, curso)
            disciplina = @disciplinas[cod_disciplina] ||= Disciplina.new(cod_disciplina,carga_horaria)

            curso.adicionar_aluno(aluno)

            registro = RegistroNota.new(aluno,disciplina,semestre,nota)
            aluno.adicionar_registro(registro)
        end
        calcular_todos_crs
        calcular_media_cursos
    end


    def calcular_todos_crs
        alunos.each_value do |aluno|
            aluno.calcular_cr
        end
    end

    def calcular_media_cursos
        cursos.each_value do |curso|
            curso.calcular_cr_medio
        end
    end

    def imprimir_relatorio_final
        puts "\n------- CR dos Alunos --------\n"
        
        @alunos.values.sort_by(&:mat).each do |aluno|
            puts "Matrícula: #{aluno.mat} - CR: #{aluno.cr.round(2)}"
        end
        
        puts "------------------------------"
        puts "\n----- Média de CR dos Cursos -----\n"
        
        @cursos.values.sort_by(&:cod_curso).each do |curso|
            puts "Código: #{curso.cod_curso} - CR Médio: #{curso.cr_medio.round(2)}"
        end
        puts "----------------------------------\n"
    end

end

