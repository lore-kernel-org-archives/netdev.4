Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798071562;
	b=l9pNvDddqJHNMq0ZeroeMFOk238ugBlWVyikK4Nie721AaPBXkKziKjwbg0eO+qQ7HyU
	 fcw84/UXAm18CsCOoOp4j3TlNHvOrwzrzEGP3kjt5wf4lPNbE88Lxnp4e0YBaheivyphv
	 70V1kByKyPSagN8Xx9Tg6Pe8ZupuolQX33u53idjidVwzseCqR4D3B/I28rDpWLRytViJ
	 ajK5dpr4MOGeqI/7jV8DAkRBAjKxnGFfhQgr/rxWgtJdJ4Nr97ScSoWkqZpzFB5AGEapE
	 clzC8I2K+A2cxjIz9DHtactjoer0bXqEjg1mLyduED8vzHcfEa9maf03JqqK7Sx3D5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798071562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=BjwMyWxoYlPUNErhGMwL0QERgL/jh0UfDY4mh+z4jsQ=;
	b=KlY+0NaBbZ5XLhEwGoMoPxN+uFbNNTmf81s2hFYqN2DS4MBMd2D/Vh4jFdZnwsWhsera
	 7pyjwG10PAHkU2Y/froyhE4TEmK2iNI88CCVvoFMtHFXNPVpiHJRmFfCctpc18S7aibH4
	 m3k1mZf2mOw5n2l7d/Y/4auj2HFxwGe+oIWQjdD+j6mvqd2skitqLGCMFcj8q5wtVRtDn
	 4scNO3lpg6ZEZG+eIrdhSkvfwKcw3NbTRjGCasgx8pgtoiDS5pDa9bOUwmO5A7Xf/6Ujs
	 ucxxhhEfhLy+1RRWl3L4Kp0aGOT4EcNMFTLDI4xyGMLmGII+r136/N4SEwuHvYt8Gaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--joshwash.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ARjgMOUi;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E3CE606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 00:19:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E3CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--joshwash.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ARjgMOUi
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4cc89e86e9eso2853908b6e.3
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 16:19:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798071561; x=1798676361; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BjwMyWxoYlPUNErhGMwL0QERgL/jh0UfDY4mh+z4jsQ=;
        b=ARjgMOUioKop1upN6mHBlIJblFt6PkAp1/oZree7E8xVDYHnUYHRQhurQRWNRKEHxz
         cw/V9huNu3YYHKl9bD/kyKfjO5e/H3FT3vT0/XlqSDItii6sOAc+nW2CBLgHQvaS6SiV
         d1nL+PzYLtnqMTx4dHcd7Q2nQU2lu6dag/VXCn3k0nJKwzNr3RAB991E8ANdytmbRGRJ
         jD2hcot1xt0QjaRDsKMh75IVi0ffwz1DkR7ZCpHkNdsQWI7I7URrCAYLFhf2W5aI7rW4
         jkgUSHX2ykJZ3dii4x1y5yF5Jv2QeDXmlJBJ/Vyh3KBEmlf+6F3wsal+Avz274kN6Zx7
         bW1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798071561; x=1798676361;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BjwMyWxoYlPUNErhGMwL0QERgL/jh0UfDY4mh+z4jsQ=;
        b=cZtw0oL9zeBBI/IE3XrgJEO5O4bZJDxHCGiEFKzBNhr4V+GoXqgJ5IYBI8PX8Mo1oQ
         8NmLmle1mrAQIWguiWzuJvvLQcfAgVHQCebE9sxeTW7RUXbZC0YBrxD4R0AdsE8QPcxY
         Gj599+smoSIotsPDxCmaTan38En6LEebMhiCqS/SOd53AweLYZEhdj1u96JLVZkAUhhI
         hh05qhLxw2nCLt/nI2vfO5HAlgZRFv4nXy9Shu0BK+e84XHRC6Tc47uT+WJiLqqR6Ija
         hayfXlB8yJncTTXerw9t0jWQWpY17lI0SlOMfLcKMxZJYHhT4bNgoONWOC5bDTIHm62D
         DwkA==
X-Gm-Message-State: AB4q+uF+2ZFO6vn13oaXL/ZUJmq91l6YHlJDZQO+lFuE6Bdm48X9Ilit
	1SGpzkQyl/aNhE+30MQYqa0uMSP3usZjxNrm5RioFZW+hLVL5d1eP4y65bmKVCCt5viKDqZrTgK
	2tHVb2fNSw22VCmUsSj7KhmD9miIxIPrrYJjvcidlNeY37OpWbvOzl3+WRXSMbsK+QPd+DpEtYt
	z1FZ5e3vxBpCzVSOsc8Ja7oJf9yEv/92qaf9T5upRhSfj1EEc=
X-Received: from ilsq8.prod.google.com ([2002:a05:6e02:788:b0:555:905c:373e])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:4f24:b0:4f4:3790:65fd with SMTP id 5614622812f47-589a2d3fe23mr6461046b6e.29.1798071560620;
 Wed, 23 Dec 2026 16:19:20 -0800 (PST)
Date: Wed, 23 Dec 2026 16:19:13 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261224001915.287248-1-joshwash@google.com>
Subject: [PATCH net v2 0/2] gve: Fix IRQ affinity and preserve user XPS settings
From: Joshua Washington <joshwash@google.com>
To: netdev@vger.kernel.org
Cc: Joshua Washington <joshwash@google.com>, Harshitha Ramamurthy <hramamurthy@google.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Jordan Rhee <jordanrhee@google.com>, Willem de Bruijn <willemb@google.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Matt Olson <maolson@google.com>, 
	Amaan Cheval <amaan.cheval@gmail.com>, Ankit Garg <nktgrg@google.com>, 
	Simon Horman <horms@kernel.org>, Jeroen de Borst <jeroendb@google.com>, 
	David Awogbemila <awogbemila@google.com>, Catherine Sullivan <csully@google.com>
Content-Type: text/plain; charset="UTF-8"

This series fixes two issues with IRQ affinity and default XPS mappings
in the gve driver:

- Patch 1 updates IRQ affinity setup to only assign online CPUs and hold
  cpus_read_lock(), instead of potentially picking offline CPUs.
- Patch 2 moves default XPS setup out of the soft reset path so user XPS
  settings are preserved, and aligns default XPS mappings with the
  NUMA-local IRQ affinities using the helper from patch 1.

---
Changelog:
v2:
- Split out the online-CPU IRQ affinity fix into patch 1 and drop
  caching block->affinity_mask, using a shared helper under
  cpus_read_lock() instead to avoid offline CPUs and stale masks across
  CPU hotplug (Sashiko).
- Track priv->num_xps_queues and update XPS mappings in
  gve_queues_start() right after netif_set_real_num_tx_queues() succeeds
  to handle partial failures and queue-count clamping on reset
  (Sashiko).
- Set initial real TX/RX queue counts before register_netdev() in
  gve_probe() and split cleanup into a separate helper (Sashiko).
- Document why default XPS mappings wrap within the local NUMA node
  (Sashiko).
- Link to v1: https://lore.kernel.org/netdev/20261203182305.3688004-1-joshwash@google.com/
---

Eugene Lee (2):
  gve: Only assign IRQ affinity to online CPUs
  gve: Move XPS configurations to preserve user settings

 drivers/net/ethernet/google/gve/gve.h       |   1 +
 drivers/net/ethernet/google/gve/gve_main.c  | 101 ++++++++++++++++----
 drivers/net/ethernet/google/gve/gve_utils.c |   4 -
 3 files changed, 83 insertions(+), 23 deletions(-)


base-commit: dab06e925883dfcb06fc13c0c5996c1288dac2d6
-- 
2.98.0.rc2.307.g244b56dba8-goog

