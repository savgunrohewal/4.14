
function filterUserResponse(user, requesterRole) {
    if (requesterRole === "Admin") {
        return user;
    }

    if (requesterRole === "Manager") {
        return {
            user_id: user.user_id,
            name: user.name,
            email: user.email,
            role: user.role
        };
    }

    //this is the js file
    return {
        user_id: user.user_id,
        name: user.name
    };
}

module.exports = { filterUserResponse };
