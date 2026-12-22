Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940789;
	b=M3obj7nzPUqcNypmKvNeDoUwTydFN8+zbWpUYg/XC+vyjKH/kxI84e4w+9lGN3NJv+p0
	 PI1zREr0MVkvrxh7Ueptj/ebgeJWgwwYDO7LQk0oSceuZH7zHTOnpUVDBRi7jeaK5ZH2y
	 FDhXYoGZgCJ5e1D7PlWTYdBuqyerv1alKBAeDW2RZs5BBrZnf8fNmCwppuo5qx29Wf9pl
	 X+cy7BbAx1vfAedvls1B9Mxs+2yOJwsu7OwoKYM16GBs2CiPKK2VSpVSas+w9o0EeTUwX
	 FDvKWTXKsX4flJAXkJX22GBdg15CiQ/1rTRE3L5D+VmS1Dn0kTbexWLSOz9YcnJ3DRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0NxB2cAeQIliuy3ii1fK+BV97pJ52+Jk+MfYvaoWAPc=;
	b=UzfkwJ/PMRdX9K+FFrPPQ4r6PjLoSpahxNKt34EpnWncII10drEWgm6YfWxpYzqWkNza
	 Nke0tmAWeLAb/kfAubIL8fVOaDHA2VzvFKaMFCW4gAk0fYLU9TEn1DtRTnXVJXPphRf6h
	 7ERTkhwLTQ+noXFTB2+jQyvdglJKdkT0AL/Jpkn5B5vn24W3Wpyks4enRWT3Eaqf6bpoE
	 QJ9rRgaFExaEzyzegAcnrbv5KvLSWMIZ0TbrWW88vHZGvnUZCKfqD2819rYXvEOi9KMAA
	 a7CHFadgqEC+Z6J3x9ky4CE6pLw70lfr4vgVYjdGbMFbkiynawl+JzG7iYWU6IZIMbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E6Qq9HqX;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B0C0606A333
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 11:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B0C0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E6Qq9HqX
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f5a104417eso5508535ad.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 03:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797940789; x=1798545589; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0NxB2cAeQIliuy3ii1fK+BV97pJ52+Jk+MfYvaoWAPc=;
        b=E6Qq9HqXCV92HUf5LQs+p9WiT111Ws1tnAubVC2ME6B2gc7WXXxgLhc6hb78EUdZSB
         0VDAY+KvR1oToB5P0DysHtCwKCzzlRNPnaFULJE4UklfCM4ibi9ZBpQdEhOLMLnFDQoU
         5aIUAHplUAMoYc1l+2yskVzhAue/uYbEpdCBl3sDWb5YnIDrIghvluQ/S6k0EgNlErzM
         mvx0rajVhv5nyRnwixI+sKw+5E7L7gNxSwBTvnvfHGrXeVfVInoJWQEyogci69XAR3M1
         tfcEjIvU6prGqH5nk/fwIFqLDOrLp3LEXzpJJgP7yCZ9W6tRhOPI84WAvCRjSLGL5dEr
         5xag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797940789; x=1798545589;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0NxB2cAeQIliuy3ii1fK+BV97pJ52+Jk+MfYvaoWAPc=;
        b=oQ1n4PzQPX7K/pqM9MUj4QDNoCdxmpNk04VWgZ0OeGUnsNNajHgeQiLtXgYYO5t+z5
         8/Cw1ER2QArV7LQmGRKDTDNxAuc8mroo9H/CeylI0SRDJOZ4tJgf4Q/D9Y1yW6Fvncvn
         5z7OWPL3r18LXFJjmu1tpayAQBrtVWehXu5AVKqlLKawNYbWhSok2x34fPVV3QEpQlUi
         fNKsjAa/kQgpWdWDwdveHEaiXGJI0jRivS+MKlL0Azxalv8aKRlWQD/Jl80uejRIcdR3
         gWJlbeQhKHp4jeadyQcOWEvbQBHHdl3ywOsPr2uL/VSzPuYeOStZ0caVymIXL6PBTYiV
         +AIA==
X-Gm-Message-State: AB4q+uFZ1Mx500enRL4aw+yV1sZhCHXYinKuv+i62Uz6tuMi8ya/WYNO
	z1mzwwJloleJznS1ZjucQSFjSEH63uMxETp3ptAaC8AMKByHu+GhQUtEIcTgVg==
X-Gm-Gg: AZFdTZfCiHS5EjddwuCr3+vR5yPAAY7K6xADGB52wcmtkdfGCgFTUAD8VTA1eRaoV4M
	sgwOqq+jGpvT0wk5jE/s+PDjSyLu0/KidjtKcOcEq3wSaC3C4MqQLHc7irP2lXfrWtbDj2JMiFd
	cBG8MXvuKtWMI5fGx7RwjspLDUGUStfPaFk9R8/Bdn3mMORrASMxQ5D24tMoVnrmHbXN7ccO50j
	9+ZE2JQpqDowTfAy3s080NVwYew0yB7FhnvhKU2k+SE8VbqyHCvbvIY5zspOGDQrnpEDaizTsQo
	wCkljaa1m4K2LSECa2NKbW+ao0rxJjGjBuFnB1zuXzbkHyQeemn2mBSkTeq1eZw2Ukom337gp7V
	JJQZb1aXqYb6C3joqdosniD+KfkFSSa1VeSTF82ki+d5gryeS83SMPHwbpRkzpW54l89zmkDsbV
	6fNr7umo1+tbhZ51L4Ril8xHcb6Sg8IPRETKCKuCIMuRwQGq/SkatPclJKJD6Bg39CrpmccEV9W
	dBjL0wSsfSc9+ouAFfibQAHd7YlV7aLfNH2TSQMetXKbcg6ulGF+8pch6uq3/507vWw39QQnSWW
	eOQckbH7l+VF9mq9NC/qjGxW3Y8pacDcy8yTma2m0yfzaSvLCp8uSQP1X2lbR22hFeYuhyFqext
	M2lb+KBjK74QNPh1L2Y4vP18obN1OvE3bDbGU+ViaCHQ4ydc814HNAXK1tKPc2v3v+PejoKJ2ZD
	A=
X-Received: by 2002:a17:903:37c6:b0:2f0:d976:655a with SMTP id d9443c01a7336-2f77213c2e5mr10839485ad.9.1797940788511;
        Tue, 22 Dec 2026 03:59:48 -0800 (PST)
Received: from localhost.itotolink.net ([1.53.115.97])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm67334215ad.60.2026.12.22.03.59.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:59:48 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: netdev@vger.kernel.org,
	linux-afs@lists.infradead.org
Cc: dhowells@redhat.com,
	marc.dionne@auristor.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	linux-kernel@vger.kernel.org,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH net v2 0/4] rxrpc: fix client-side use-after-free and BUG driven by the peer
Date: Tue, 22 Dec 2026 18:58:03 +0700
Message-ID: <20261222115807.289718-1-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Four related bugs in net/rxrpc, all driven by the peer that a userspace
AF_RXRPC client socket has called. The commit messages have the details.

1. rxrpc_post_challenge() uses the freed socket of a released call.
2. A call aborted from recvmsg() is never disconnected from its channel.
3. The ref taken for a queued CHALLENGE is leaked if the connection is
   already aborted or the local endpoint has gone away.
4. A client connection displaced from its bundle keeps its ID for too
   long.
2, 3 and 4 can each end in "kernel BUG at net/rxrpc/conn_client.c:64".

Changes since v1:
- Patch 2: hand the abort to the I/O thread with rxrpc_propose_abort()
  instead of completing the call in recvmsg() context.
- Patch 3: also drop queued packets when __rxrpc_use_local() fails.
- Patch 4: only remove the ID if it still belongs to the connection.

Tested in QEMU with KASAN on net 035e85510185. Unpatched: both
reproducers hit the BUG and one also gives the KASAN report. Patched: no
report or BUG in five runs of the reproducers, the call sanity tests
pass, and two runs of randomised packets gave no report.

The new path in patch 3 needs a CHALLENGE to arrive between the flush and
the release of the local endpoint in rxrpc_release_sock(). I only
reached it with test-only delays added there and in the work item. With
those delays the connection leaks without the new code and is freed with
it (one run each).

Not tested: kernels without KASAN, a full RxGK handshake, kAFS.

The fixes were written and tested with the help of an AI coding assistant
(Claude); this is stated in the commit messages.

Lee Seong Hyeon (4):
  rxrpc: Fix use-after-free of the socket in rxrpc_post_challenge()
  rxrpc: Fix call not being disconnected after being aborted in recvmsg
  rxrpc: Fix leak of conn ref if a CHALLENGE is queued for an aborted
    conn
  rxrpc: Fix release of the ID of a client conn displaced from its
    bundle

 net/rxrpc/ar-internal.h | 27 +++++++++++++-------------
 net/rxrpc/conn_client.c | 17 ++++++++++++++--
 net/rxrpc/conn_event.c  | 43 ++++++++++++++++++++++++++++++++++++-----
 3 files changed, 66 insertions(+), 21 deletions(-)


base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e
-- 
2.53.0

