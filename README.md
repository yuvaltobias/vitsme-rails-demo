# Vits.me Rails Demo

A Rails 8.1 demo app that authenticates users via [vits.me](https://vits.me) using OpenID Connect.

Uses **Person** (not User) as the identity model, with a unique `solid` column storing the vits.me identifier.

## Setup

```bash
bundle install
bin/rails db:migrate
```

Register your app at [vits.me](https://vits.me) and set the callback URL to:

```
http://localhost:3000/auth/vitsme/callback
```

Set your credentials as environment variables:

```bash
export VITSME_CLIENT_ID=your_client_id
export VITSME_CLIENT_SECRET=your_client_secret
```

Start the server:

```bash
bin/rails server
```

Visit `http://localhost:3000` and click "Sign in with Vits.me".

## Available vits.me Scopes

This demo requests `openid` and `name`. Additional scopes you can add:

- `nationality`
- `age`
- `birthdate`

To request more scopes, edit `config/initializers/omniauth.rb` and update the `scope` array.

## Extending

- **Add scopes**: Update the `scope` option in the OmniAuth initializer and store extra claims in the Person model
- **Store more claims**: Add columns to the `people` table and populate them in `Person.find_or_create_from_omniauth`
- **Add providers**: Register additional OmniAuth providers in the initializer and add corresponding callback routes
