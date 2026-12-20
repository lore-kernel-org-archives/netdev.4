Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797780951;
	b=i9ji5wttx5baFZh8dH1xE/az8htn9cxifa7S7BkDd11fT+pahhIV0sTFzps9oVtb3YFF
	 zpIUE9PAUAoDa7Nulo26dd8fYqTHW7USPCEs+EwVUdT7k6O5KBh/ea7I6Eh+7apo+AD0W
	 U3i+fb+RSshJ+KAH2vXUnv8Ow3zI96s9rato+n+Ng2+ZuwD0vBDQW1n855za/MSOprxpP
	 gFnM/K2Dn0a/o+QZlbBwClS+J4k+vybHqStEeGRCAtolBpxbPDqdtw3Rp7VJXM4ZZS2oX
	 THMuSYKoMBwZ2744GWSqZHtjmZ2GDpPtkWfevpHZYaWXn5C4rWItCJ7ZbznAwJSFBZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PwxtWVkI5Yd5krXChJur4yCl4SMZ4m+LFMZ5cntp4fQ=;
	b=ko6fCJ7/uFsBBxeBlp0p0WwqElNrmMf1ELJec/g3wQi4lxj3Zw6w4aQsepSWUErZZaaz
	 n0elcmSWwKOfOxWmOQwvmK3KBzFVmHDQEde6zRx2oo50ZKleNXtgivvNuP1cD+J6iuM3O
	 M56GGRGyQbs94Xf3FSPbTKohnOSmmn5mmuDMYjEGKeBNJi4WOTHzVWYlosWarT8HctZPs
	 KV8es+UNzOHxd1GU1T7hGFpSmCmeGJVoA29kFSUDSPS5p81LWNDMC4f5mH4r12eFMmqbU
	 VpASP+HXvkevRZBZnIX3gNzwEsFWTd61AApUA5H9rhbIwEl/n/CSbZ0VOBsM1s+TX9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AIs1AFob;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED077606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 15:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED077606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AIs1AFob
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so2536791c88.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 07:35:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797780950; x=1798385750; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PwxtWVkI5Yd5krXChJur4yCl4SMZ4m+LFMZ5cntp4fQ=;
        b=AIs1AFobBt5Ekb1iY2RPfv+8qIFkSBVz1d7J3KSy986tPMT216ScIy38tM3qUzfc3z
         0HJtfQq9dD0TbRnB1Mns/cKkpWLCTuk7UDGrIVtUgrSZfzPd895zL4tpm4spctwVatAP
         x3k7ID170vebOo+Qw5VHuQd/tBaa6IUccPrufA7h6gnFv7Qq/4KXBVKNTyfavUaUydIP
         3LTMSv+WaZSXFgEMqNIqX9ZFBf6mrTBTXrIHSiRFPXPymt/yTWt2h/MN0vqNLHDERjex
         bLIffBRGeSOEhO7VaqdfKyjH/Y90GfOaOysM92vU0m4+G/lpqXZvmtugkSnSWq173swG
         uPaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797780950; x=1798385750;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PwxtWVkI5Yd5krXChJur4yCl4SMZ4m+LFMZ5cntp4fQ=;
        b=PCe0A89RS3p/zP8kobOFKetL//S6NzDGo/IAmACprLr7Xno9qKrn/OIcDVlrJ6VDVP
         Etx8it3W6fCPCvvxxI4xfExnEUJxyOtDKa2o6X8MsPJ+HXC0CzuJtSoNtfMOYFaASHVo
         REEHZDEhXYGI80s3k7I1fvgnSh7dmn6SA8lZzGyFV9SVDIvYq6+1HN5ve4aNY0uCNCrn
         NBx2C5WnQv6jyxdUzQZ/lPkKcuhIQX4GFb6nS9cqjUmkYbVII9MeXzU1gsJsZZiPU3TJ
         WB5KA6gzmn6sXrR2A9oXBNbf2LUWghCzRS+KLii5ZyRFnan+cJkX5jWEB1+6BxW/FuI2
         QwnQ==
X-Forwarded-Encrypted: i=1; AL+hErHnRaV6aMjaUastisbbK5ZBDxukViXbBGQk1Idh4rR1YhgB2rDp1mpJuLcSZghxnruhjfyUJHo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzfLyvD+3bv3ZXJGvK/0zlwxg7NPxbvYvj+KNYLdPP+PhneX/m
	tgNnOnjCLzbHseBeQKvFS8Wu7cHFMHYlf2xm8REq7grQdHBgXpjVvuNX
X-Gm-Gg: AZFdTZcy9vCbm2nYx+hdY+w7SlCvmJ4LA1JjvEpJAmVxeFh00wWvQ8qKE4tmb9kKMCs
	qx7l507yneocOS+NZknMFjLrHt1pfUjphSdkQOrFZjj0ikilsqaU4YKA1cWcqB0+ElKI3fmZQ4A
	3ZMeojCCgXp8at4LYEfjiX6lkjMcFQaF3424DhuaPYDcWKrZm+dNC7nXC7vvyXUGhj5hIFO7oh2
	NyUiZndXnhKEhuj4uSCzWQFrs3EVz7c0bYzaLt9tBegUjduAwBLL9a9edOwMvLMWIhf9HZTqpSq
	fZUOX6qR8U8M8JE0kaEDKx8nSWb03jQ2catwuE0inA9DS1M4z/vgWGpKX6iiDufIl6+tuKimR8D
	zY0q9VZBeeoX5gSszIDIDyU7Z5j1VRedI/ZwzPIPy7T4XNJsZS8cATI1j+Hb3UytGxR5m2fTBPB
	eRkBjXim22gWLJ8rqy38LujqwqhLvIVl0k3Pgabya10Afe5K8t0OgcS2omHFsuh0+/UQKPtBnvl
	7ENrW1pTV3sfrbJ5Y6Dl9rflfMN/WS1nSTHLQrDICFOHCHTX4+50b6JiYmoRQajX/8ZQhrzKjOH
	6546vGk5KMQigW9mhVgpjvUYdx9qm/XjjTNQ4Ao6RBKpB7XFJM8KQjQkiTc2nvt/ySFS/6Gn//x
	lcqFEmfIZwqBWYg==
X-Received: by 2002:a05:7023:e61:20b0:179:a1d0:be39 with SMTP id a92af1059eb24-1c1c3fba0abmr3828331c88.29.1797780949897;
        Sun, 20 Dec 2026 07:35:49 -0800 (PST)
Received: from Desktop-Devnak.lan ([182.146.229.118])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm15595861c88.12.2026.12.20.07.35.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:35:49 -0800 (PST)
From: Beyonme Devnak <devnakx@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	cake@lists.bufferbloat.net,
	Beyonme Devnak <devnakx@gmail.com>
Subject: [PATCH net v2] net/sched: sch_cake: ensure cobalt waits a full interval before first drop
Date: Sun, 20 Dec 2026 23:35:35 +0800
Message-ID: <20261220153535.1192-1-devnakx@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Fresh or idle CAKE flow buckets can trigger a premature drop or ECN mark
on the second over-target packet without waiting for p->interval, due to
two issues in COBALT:

1. cobalt_vars_init() clears struct cobalt_vars with memset(), leaving
   vars->rec_inv_sqrt set to 0 instead of inv_sqrt_cache[0] (~0U). As
   noted in the comment above cobalt_should_drop(), entries 0 and 1 of
   inv_sqrt_cache[] are ~0U (~1.0 in Q0.32 fixed-point) so the first
   over-target packet schedules vars->drop_next at now + p->interval.
   With vars->rec_inv_sqrt == 0 on a fresh bucket, cobalt_control()
   computes now + 0 = now instead.

2. In cobalt_should_drop(), schedule is computed from the previous
   vars->drop_next before the over_target && !vars->dropping branch
   updates vars->drop_next, and is not recomputed afterwards. If the
   bucket is fresh (drop_next == 0) or has been idle longer than
   p->interval (drop_next in the past) when an over-target packet
   arrives, schedule remains > 0 while count becomes 1 and reason stays
   QDISC_DROP_UNSPEC, so the activity timeout tail overwrites the newly
   scheduled vars->drop_next back to now.

In both cases, on the very next over-target packet, count is 1 and
now >= vars->drop_next, causing an immediate drop or CE mark instead of
waiting a full p->interval.

This was hit in a home OpenWrt router setup (Linux 6.12.122 x86_64,
2.5 Gbps LAN to 65 Mbit non-ECN CAKE on PPPoE WAN, ~166 ms RTT remote
host), reproduced with simultaneous LAN/WAN packet captures (packet
dropped 0.18 ms after sojourn first crossed the 5 ms target, cutting
single-stream CUBIC to ~8.4-9.6 Mbps), and traced in sch_cake.c with
AI-assisted code inspection. Rebuilding sch_cake.ko with the rec_inv_sqrt
fix eliminated the first-second premature drop and raised 15s single-stream
CUBIC upload from 8.39 to 38.2 Mbps (Linux 6.6 client) and 9.58 to
36.4 Mbps (Windows 11 client) at the default rtt 100ms.

Initialize vars->rec_inv_sqrt to inv_sqrt_cache[0] in cobalt_vars_init()
and recompute schedule after updating vars->drop_next in the
!vars->dropping branch of cobalt_should_drop().

Fixes: 046f6fd5daef ("sched: Add Common Applications Kept Enhanced (cake) qdisc")
Signed-off-by: Beyonme Devnak <devnakx@gmail.com>
---
Changes in v2:
- Recompute schedule after updating vars->drop_next in the
  over_target && !vars->dropping branch of cobalt_should_drop(), fixing
  the case where a fresh (drop_next == 0) or idle (> p->interval) bucket
  receives an over-target packet and the activity timeout tail overwrites
  vars->drop_next back to now (reported by Sashiko AI review).
- Add runtime discovery, reproduction, and verification details to the
  commit message (requested by netdev-bot).
- Drop Toke's Acked-by from v1 since the code changed.

 net/sched/sch_cake.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index c1652c0..53dac4a 100644
--- a/net/sched/sch_cake.c
+++ b/net/sched/sch_cake.c
@@ -428,6 +428,7 @@ static void cobalt_invsqrt(struct cobalt_vars *vars, u32 count)
 static void cobalt_vars_init(struct cobalt_vars *vars)
 {
 	memset(vars, 0, sizeof(*vars));
+	vars->rec_inv_sqrt = inv_sqrt_cache[0];
 }
 
 /* CoDel control_law is t + interval/sqrt(count)
@@ -546,6 +547,7 @@ static enum qdisc_drop_reason cobalt_should_drop(struct cobalt_vars *vars,
 			WRITE_ONCE(vars->drop_next,
 				   cobalt_control(now, p->interval,
 						  vars->rec_inv_sqrt));
+			schedule = ktime_sub(now, vars->drop_next);
 		}
 		if (!count)
 			count = 1;
-- 
2.43.0

