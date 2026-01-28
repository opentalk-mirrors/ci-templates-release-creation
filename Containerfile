# SPDX-FileCopyrightText: OpenTalk GmbH <mail@opentalk.eu>
#
# SPDX-License-Identifier: EUPL-1.2

FROM git.opentalk.dev:5050/opentalk/backend/containers/rust:1.93-trixie

ARG GIT_CLIFF_REPO_URL=""

RUN apt --update upgrade -y
RUN apt install glab just

RUN cargo install cargo-edit
RUN cargo install --git ${GIT_CLIFF_REPO_URL}
