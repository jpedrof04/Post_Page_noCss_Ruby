class UsersController < ApplicationController
  # criando metodo, criando um objeto vazio na memoria pra preencher
  def new
    @user = User.new
    # isso é como se fosse "prepara uma caixa vazia ai pra eu bota coisa dentro"
  end



  def create
    @user = User.new(user_params)
    # aqui voce bota os user_params dentro da caixa vazia

    if @user.save
      redirect_to root_path
      # aqui voce salva e redireciona pra pagina inicial
    else
      render :new
      # se der bosta, renderiza a pagina de cadastro dnv
    end
  end

  private

  #  aqui a gente define os parametro do arrombadin do user
  def user_params
    params.require(:user).permit(
      #  obrigatoriamente tem que ter um user, e dentro do user tem que ter esses parametros
      :email,
      :password,
    )
  end
end
