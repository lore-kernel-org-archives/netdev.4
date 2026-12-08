Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796694733;
	b=EDO/qWEXnhpyqn7oSUOCQg7gYHkN9taz+sO6F0m98Gie+CkulAfYUJvUVJrxin5T0g0l
	 aNowEbbzXd7O1D9I0wQCHD4fMw2Y+9o7f3mr0I5ppx9MjdAzeDeENPrcD3X49mVN/3BOE
	 9S3ojDoY2fO5q0/MgEJ82HkfToQzkCG0EHcXsSzuTxtxVZYhN3wLnZRME5yOvPCUxk3zO
	 MLWHfScQ3ABHGt61yh6QP3EfiyLLO2zq6nvYWIpp6JJMKQ/6BOE/OMtVJEyboWUy/DZQ9
	 qr9uTef9I9fciBKnlNYSP/kBMtz2ob6i16Fg+DShkADP7fbQbFtTT2hSjO54613OD9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694733;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pe/qQ7pPQdK1HOtVYmw364HQqZyAMeKMpGSDHnJdmPE=;
	b=mewY1qRxaNDoF04BYfPmk372eD2FvTVvD7zeNlh2IIIllD56kEBumJZE35HEpEt5gIMb
	 IPNgrYQoSh9rOjGRxYZyY8/fZRoG8Kokra/eZoHNN4xdPj85qLMwQPQonDLuxVGR5CFMG
	 nJOddaLAaNMlSF1iJEwks45dQ0JUelq8EGgziBCkXT26o9t1/w/obbQXOE6FMN2FUCLRl
	 8CaEixN0FFfrbNvLI5XimDhZoihL+euuOg6kuRVf8QnXtr3fwvrMGN+nQMd1J19kJQAcM
	 0V6j7RQfaOTDFDRbwpOO3EsAUMUb1IpTaA8QSii3IUX/GHBxlHnL+psPjHcM04QacPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eEHsrwkz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8904606A697
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 01:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eEHsrwkz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796694732;
	b=ehiStk7cLBWSgVVSABf9TS1AA0ailPr6SokAMBa/zizzkHK5ROKww6O4YLtMQTIc0yIR
	 XwHMBMxyp45yw4Gos9j+CIehfrTEsOuzk4gqnyAHAckBkTnYAF7vDI0J+r/eHEIX9lM26
	 HLMSzv0WUAmfQWDPOio5L8ndPOD44y2XECnkqzrqoeMZz4dyLL+nl2QiDCzIRyf6YlzW8
	 yB1NZIIfy5FZQZjexNPK4vMIgW1b2kq9+Wwj5MSWIinxfMzcTEgkIb0TXT+F21nXSFVpy
	 Yvu3MdxaPhnSl9/DED81FVyyE5mbZ+jdJZW+z4+gMa08/EuNqjoi3vXc0XdqSWr0Ntg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796694732;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pe/qQ7pPQdK1HOtVYmw364HQqZyAMeKMpGSDHnJdmPE=;
	b=sjeIFYj18tmb+Bf6JawpHZX3SoyKS0qhy1+o4KjrrqXLS1PgZNOf6jLnf4XfMbC17ZVm
	 ZJuWUGfwQGDu0YtUQZXqwjj+IafTAXbRQDFK84DLXBwymdTB1oDfEcjAKAErDctR/RXIS
	 yELeBE15XoLXDW6NOa2n/mxs0YphKU7BZvbCazCp2cx37s6NSlKtjLtYf/MpoRUj/06c4
	 Z61jrsVmuspwfPZCe8K8seRdhp7XkQNd/vE5ITdE9yD1tszrLa6bK3mF9RZZDT0pnD1qH
	 Ej8dG2YJDVEgZRQiiUg/4qUu/KIhtw7cGow1WfyAG55UkwvRdWvFRzhEcY2B2GVZQqw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BB4691F00A11;
	Tue,  8 Dec 2026 01:52:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796694732;
	bh=pe/qQ7pPQdK1HOtVYmw364HQqZyAMeKMpGSDHnJdmPE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eEHsrwkzrzejRJc0LYsj43dg+uPwviWCgJv5xatORQklXBB3TqyFkbLpQouXdT8vT
	 3H8OA4FcOyLx0YNhon2Jp7jbbI6p5HXU3MXOq9v1UVi425i5dmiKsjYqOLkhBP1Mzq
	 aYlu915UlzkecOq9pHd3XsCRJCLFUU83aauKb1W7JLw/dht1MtjS+KD3UZI7oo9gZD
	 ryaUJ2DQckc8F/Sjvb5rVkx4RB6ByUbJQlfTrZtojdC3909Nnn9SnhvmCvK7Wyrq09
	 wwnjJ4RuIV0VoIuZiv+J2sY0lolEPIaojHs7Yh3icsdWCq4gBGvLJfNyDAfRKVjpeK
	 NFx4hOVHGb5dw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4C7B45107B;
	Tue,  8 Dec 2026 01:52:11 +0000 (UTC)
From: Vincent Jardin via B4 Relay <devnull+vjardin.free.fr@kernel.org>
Date: Tue, 08 Dec 2026 02:52:05 +0100
Subject: [PATCH iproute2-next v2 2/2] testsuite: add test for lisp
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-iproute2-lisp-v2-2-2351d992fa39@free.fr>
References: <20261208-iproute2-lisp-v2-0-2351d992fa39@free.fr>
In-Reply-To: <20261208-iproute2-lisp-v2-0-2351d992fa39@free.fr>
To: David Ahern <dsahern@kernel.org>, 
 Stephen Hemminger <stephen@networkplumber.org>
Cc: netdev@vger.kernel.org, Matthieu Baerts <matttbe@kernel.org>, 
 Vincent Jardin <vjardin@free.fr>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796694730; l=2425;
 i=vjardin@free.fr; s=20260525; h=from:subject:message-id;
 bh=op13t08SGt5rgwVOSlZNSvn2dBgC84q/dW8yAOBGHuw=;
 b=4ilwQBvrNKBNd8zjqwT9Rs0dRwQ5lRaP0PnkTTNKZWsIcEMUdIdttUsH69sYZiKOJACbGpPeb
 i8BFkXtgSc/AzPHK3qNoQhS72wG1XHhV8/ZcOV5GUKaG89/Kn8dQ/9y
X-Developer-Key: i=vjardin@free.fr; a=ed25519;
 pk=hppgLeFpGpKOi7LNwGEZ4jOYofJCoGd4Jf1ltAabiLw=
X-Endpoint-Received: by B4 Relay for vjardin@free.fr/20260525 with
 auth_id=871
X-Original-From: Vincent Jardin <vjardin@free.fr>
Reply-To: vjardin@free.fr
Content-Transfer-Encoding: 7bit

From: Vincent Jardin <vjardin@free.fr>

LISP checks

Signed-off-by: Vincent Jardin <vjardin@free.fr>
---
 testsuite/tests/ip/link/add_type_lisp.t | 58 +++++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/testsuite/tests/ip/link/add_type_lisp.t b/testsuite/tests/ip/link/add_type_lisp.t
new file mode 100755
index 00000000..2cba3079
--- /dev/null
+++ b/testsuite/tests/ip/link/add_type_lisp.t
@@ -0,0 +1,58 @@
+#!/bin/sh
+# SPDX-License-Identifier: GPL-2.0-or-later
+# Copyright (c) 2026 Vincent Jardin <vjardin@free.fr>, Free Mobile
+
+. lib/generic.sh
+
+# Skip test on a kernel without LISP
+NEW_DEV="$(rand_dev)"
+$IP link add dev "$NEW_DEV" type lisp id 1 2> /dev/null || ts_skip
+$IP link del dev "$NEW_DEV"
+
+ts_log "[Testing Add LISP interface (instance ID)]"
+NEW_DEV="$(rand_dev)"
+
+ts_ip "$0" "Add $NEW_DEV LISP interface (instance ID)" link add dev "$NEW_DEV" type lisp id 101
+
+ts_ip "$0" "Show $NEW_DEV LISP interface (instance ID)" -d link show dev "$NEW_DEV"
+test_on "$NEW_DEV"
+test_on "lisp id 101"
+test_on_not "external"
+test_on_not "local"
+
+ts_ip "$0" "Del $NEW_DEV LISP interface (instance ID)" link del dev "$NEW_DEV"
+
+
+ts_log "[Testing Add LISP interface (local RLOCs)]"
+NEW_DEV="$(rand_dev)"
+
+ts_ip "$0" "Add $NEW_DEV LISP interface (local RLOCs)" link add dev "$NEW_DEV" type lisp id 16777215 local 192.0.2.1 local 2001:db8::1
+
+ts_ip "$0" "Show $NEW_DEV LISP interface (local RLOCs)" -d link show dev "$NEW_DEV"
+test_on "$NEW_DEV"
+test_on "lisp id 16777215"
+test_on "local 192.0.2.1"
+test_on "local 2001:db8::1"
+
+ts_ip "$0" "Show $NEW_DEV LISP interface (local RLOCs, JSON)" -d -j link show dev "$NEW_DEV"
+test_on '"id":16777215'
+test_on '"local":"192.0.2.1"'
+test_on '"local6":"2001:db8::1"'
+
+ts_ip "$0" "Del $NEW_DEV LISP interface (local RLOCs)" link del dev "$NEW_DEV"
+
+
+ts_log "[Testing Add LISP interface (metadata)]"
+NEW_DEV="$(rand_dev)"
+
+ts_ip "$0" "Add $NEW_DEV LISP interface (metadata)" link add dev "$NEW_DEV" type lisp external
+
+ts_ip "$0" "Show $NEW_DEV LISP interface (metadata)" -d link show dev "$NEW_DEV"
+test_on "$NEW_DEV"
+test_on "lisp external"
+test_on_not "lisp id"
+
+ts_ip "$0" "Show $NEW_DEV LISP interface (metadata, JSON)" -d -j link show dev "$NEW_DEV"
+test_on '"external":true'
+
+ts_ip "$0" "Del $NEW_DEV LISP interface (metadata)" link del dev "$NEW_DEV"

-- 
2.43.0


