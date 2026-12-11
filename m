Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990488;
	b=p4X2wpCfJb1prYahvofEykyntYoESG0+dZY0G4vx1xn6T8AxMx3rUbYNoSrbYI8DqeQC
	 KmV8UQyNfcqtfCDiTlF/vv1y5JOQq+QQSlCrfjzVM0hSkta9O6//x4T+iTRv0o13l2vK+
	 O2ppPB+Fc4P6iDd0QWm/4qlusBthyMNt38EhB1h2n+htpaIGArULk6Ip3UtLup8Lw9p/B
	 TMxpzk3W+g5D5obu3J/sGz9Wk4jQvQ6soMKerPYsC4D+TDODcrKKzm+e9m19zDf5Xdpzw
	 Y2g6XKtWF26JYm5aNz7NGpzRvKD76QwbQzSRLRpOcf0vyQOW0dONXWyvjVzn1kgertQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BWM1Xd0WKJOW+DujkpmkJzhxz6GV5TS8BnG2GPkx6pI=;
	b=J9Uuz9BYwxXSGA6JeuhxFOkJTu3RF7UHHTiYJYNe2VFM+71xVBxB26n09i/88i61Dv1V
	 ycpYDDXfnKCX8oh73Aswl4DYutmPnM9qRshDP2vBP7+109g8h+RcF4+MkaucyRRhdIrcp
	 OxiNRjcC1sPLTXlNb5EuRR79n43xkDcgui4ALXnUp/QvDsVfHdu5hBTSBh97ynfe9IM40
	 OOiWZhfeE79ikm3vDMHTFeaTzA6UYrNH5tzGm1K4P2RcC6mJGXr36pHrWkw8pWJZ8xkgI
	 SwkGcRp4zJrg+q+DGAzzfbS15cIeoq5130neM4YELZv5sMzDfNdrjKBVI5/48ye3GBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bhEwyk+o;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2BDA606A32D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 12:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2BDA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bhEwyk+o
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so710328a12.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796990486; x=1797595286; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BWM1Xd0WKJOW+DujkpmkJzhxz6GV5TS8BnG2GPkx6pI=;
        b=bhEwyk+o0Qz+9YR5xxkdnH3dm0dSJpcbaILbbDPoKnvG+uCzbT+v1HfmTSEZ+OhEYo
         bCnyPwr32URjefVYav3obm92nSY9bvsx77Wm6z+4/REMY1FjCnUhhrt0PK9F6NIRDP+W
         JoehnSUPbJPpTpJOgukW9FzDHF/exlOSwH64IAqtYjJ5/xrucbIGUUxo51gep1axeYWr
         gYOEUMisLGB4n/W4VOKXTsc9DdVN8cQnbTmQCHQ8mn+UaM+vM03nwFMMp5QwrQQRWmF/
         WYy5YeFTXW/nzcGD9vHfoUMrgltJ5ciYyoBwFiB2rB3v0uUYGe4DF3FrhvTmOWudcAT5
         rENg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990486; x=1797595286;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BWM1Xd0WKJOW+DujkpmkJzhxz6GV5TS8BnG2GPkx6pI=;
        b=Qxy1j78IcnU+GWcyxMZ14N7JNaBEXGJhNbKdgVeo4EbAKGfiAk2LVkFlrQcCKQE4jp
         JjZnySnxupygJFBulRabqhGLuHzyuo4HPpj3c+DKZGS5aiwYOuWs2I1nsSDI8airEJiH
         Sp00kZNThWNxuVexh7a+xc36yUjpmYL/E/Kh1LGB8qmnErtMp2RZgtxdMANDjPErzYjQ
         CZoz/HPSOj2ecfY0l+CS/QxyyL67zxTCmGAdvpGV6/AUunft7TfWFbgHUCqcYON6bhg+
         qKfJ/ocH+sruHEZt95xpZtdDFaZ//9VfyBk6xs6WvIKgh988Gora/BSzyF1u+1cvEYZa
         JjIQ==
X-Forwarded-Encrypted: i=1; AL+hErE7y24LX2JOdA4iAvjpF2loXexo7g3WmWjU4m97WhjCwwCYbNpvqXhWS24e5cPiNYYdM1dCDeE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGGjyqO6UBRjVTkAlfZ/T57YrNmfE5OyT6PhX7YqAW+6yE6/n3
	32axm2hL7/2nEbeuohq0pY4OH9i8/rnkJAU+XN4Mor9zkFYYi/y/J/k5JHuCfXFTIZpjAA==
X-Gm-Gg: AZFdTZebjp8/b9d6mqbYkO+ZaCT1FHxaPIbOwu9K1QzvaslM1MMXlwTLmDs5mS/KYUh
	gl54neXvP1D3zCRi0Ey3oyfEBA1/+Ez9GMsN2pKByg4abqUYFC4QXkFW1yx3v9rQ3HyYmKAKv7C
	mz2GXIMgbmDAg+uiBT3xT+6WiTDHRYOUwU60w4EsbabWARvpnfUjMFLzIYh9i+J1JMKOtjbQnZU
	COUywjLL2oRah8aVbIx32q8CG+ud0FXxHqwZiTwEmVy+VyGSi7E4MN01YeYRpznxU02UD7FA54D
	Ta9ehInXpUrcV9Y2xJiERjT1JY6XsAxaIMbyJ5uhh9v3TLHdEGsKKx6A7Jk+zrouEcPh22PNAcQ
	GickTeadW2RwzCe9Fpzc/stxLP7KS+UymCIHmjhUd2dvOSwrPfMVFpPOiNFTih7JhZH3ZbKPm3A
	cU6ty6k1BEqbZxKXGoROSHYSPZh1Ry4s2jcdsX9B0+RPmARL4cgxzNqnImzx5tUw9xIpWRw9CAL
	8hNYptG2gSnkHgeYQ4Cq82kVScqYy0GqE2KwWzBmzxvwii1H1L1p/R899at414nODfB6l6HmHhX
	ivTxr3zDd2L5kQxMcK6G6HXlsXibOTKg2qoSjf8X3iRNs6Nk6CtdzWZSTD4otNmOfBBkr2DrtQT
	A3URUo4gwFvCubHSMfRjucBWzO57BZMYIE3MgHxi4fnxdXqosUf5SFoWpZ/xVGNYCR0p93MuNxo
	Cvb7yGRWeJXNHKcV5yOaEmCxn7NZa+rs8LgreKS60UHl8LOF7lCDf3J4U=
X-Received: by 2002:a05:6402:2803:b0:6b5:646b:2c39 with SMTP id 4fb4d7f45d1cf-6c16d360cf7mr1265688a12.30.1796990484550;
        Fri, 11 Dec 2026 04:01:24 -0800 (PST)
Received: from Ubuntu.lan (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c160f25a59sm652444a12.35.2026.12.11.04.01.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:01:24 -0800 (PST)
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net/sched: taprio: fix race between taprio_change() and advance_sched()
Date: Fri, 11 Dec 2026 13:01:17 +0100
Message-ID: <20261211120117.1091586-1-krystianmkaniewski@gmail.com>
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

advance_sched() picks the next entry under q->current_entry_lock, but
writes the new expiry with hrtimer_set_expires() only after it has
dropped the lock. taprio_change() calls taprio_start_sched() under the
same lock, so on another CPU it can run before the callback takes the
lock or after the callback drops it, until the expiry is written.
taprio_start_sched() then reads the expiry that has just fired and
queues the timer with it, in the past.

If hrtimer_start() comes first, advance_sched() changes the expiry of a
queued timer from the old one to the end of the new entry. The timer
keeps the place that the old expiry gave it, at the head of the queue
of its clock base, so timers queued behind it with an earlier expiry
wait until it expires. If the clock base also keeps the old expiry as
its first one, every hrtimer interrupt on that CPU until then ends in
the hang path of hrtimer_interrupt(). Otherwise hrtimer_start()
replaces the new expiry with the old one, the callback runs again at
once and the entry it has just started gets no time.

Cancel the timer in taprio_change() before the schedule is changed.
hrtimer_cancel() waits for a running callback, and only taprio_change(),
which runs under RTNL, and the callback itself arm this timer. So
taprio_start_sched() reads the expiry of the last callback, and the
callback never writes the expiry of a queued timer. advance_sched()
takes only current_entry_lock, which is not held at this point, and
taprio_reset() already cancels this timer with qdisc_lock() held.

Fixes: a3d43c0d56f1 ("taprio: Add support adding an admin schedule")
Signed-off-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>
---
 net/sched/sch_taprio.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
index 4f69ef3d847a6..79c00be6358be 100644
--- a/net/sched/sch_taprio.c
+++ b/net/sched/sch_taprio.c
@@ -1998,6 +1998,14 @@ static int taprio_change(struct Qdisc *sch, struct nlattr *opt,
 		if (admin)
 			call_rcu(&admin->rcu, taprio_free_sched_cb);
 	} else {
+		/* advance_sched() sets the next expiry after it drops
+		 * current_entry_lock. Stop the timer and wait for a running
+		 * callback, so that taprio_start_sched() reads the latest
+		 * expiry and no callback rewrites the expiry of a queued
+		 * timer.
+		 */
+		hrtimer_cancel(&q->advance_timer);
+
 		setup_first_end_time(q, new_admin, start);
 
 		/* Protects against advance_sched() */

base-commit: 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40
-- 
2.53.0

