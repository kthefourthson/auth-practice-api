class ProductPolicy < ApplicationPolicy
  # NOTE: Up to Pundit v2.3.1, the inheritance was declared as
  # `Scope < Scope` rather than `Scope < ApplicationPolicy::Scope`.
  # In most cases the behavior will be identical, but if updating existing
  # code, beware of possible changes to the ancestors:
  # https://gist.github.com/Burgestrand/4b4bc22f31c8a95c425fc0e30d7ef1f5

  class Scope < ApplicationPolicy::Scope
    
      # how do we want to filter the data
      # for the index action
      def resolve
        if user.admin?
          scope.all
        else
          scope.where(user_id: user.id)
          # posts published
          # scope.where(published: true)
        end
      end
    end
  
end
