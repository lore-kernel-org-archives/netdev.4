Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797707781;
	b=FQP+YF/IqaRsgjawm/K46cGGh+GKtkEiXYyrpSOBUZqxvo0VqEtlxMkte5MJnnzbtTEr
	 ftdaQtkSELal6JgxvE0tR6fbgd+eWcT/Qgd2x5v646yE3f0rLrmHITuZIRmQCzRvjTAt3
	 LfckGx7roAOL/CCkgti7wP7nk6jAFlAld2aVb0er8ekhN3mhuIworVDbB+kVYBsgef/IA
	 xTDOqocKX6A2QA2muAqhq2jNMooJ/g1qUy8l9Ui/RaTcMM8osYYvsfVrKskrmyR0G74SU
	 FDd2JC26jkpA09QKmUAoswUcmWk/7KNAT1sqguoop0F3LNhtwTRR7xnaGX97pEO+7/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797707781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NqTKi9/FtLDg+qADSWPKrpe20SUN2H6JAlRPhcTdMaU=;
	b=RYzzfhmaeWNEkWfJo7qk/FVFNyAZxoTfI83GBw5EXUIH7XCmuOVX04WqOS9r6eZ503Hj
	 hHgFLdzn4N1TJDGmxQW/i95qg/JiqtyKmgCS2Zvba/8yVwDyFo7wvc+7LxcdlxFL7EImH
	 E+sPvp0XDQ/6r4zU1g8lMy9niEYPjM4Z3EBDruMOXl/V1DA586378+TvP8+WifLe7dJ3u
	 +6MiCebFOwBRFc2At+RPnJ3OQJqKpl0Xod9SO02Od+SfjQzkjSL3kwZ3hqZEH3XgWHumP
	 iIRKalKt2eVjN0HYA0E0a4Mgg6Om2EcO1+gvpVL2cjivZeufIifuoB8HxqIZbnX/36g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=heapracer.io;
	spf=pass smtp.mailfrom=heapracer.io;
	dkim=pass header.d=heapracer-io.20260707.gappssmtp.com header.i=@heapracer-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=djiEBZ5V;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C33606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 19:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2C33606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=heapracer.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=heapracer.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=heapracer-io.20260707.gappssmtp.com header.i=@heapracer-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=djiEBZ5V
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-9247464b072so360806d6.3
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 11:16:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=heapracer-io.20260707.gappssmtp.com; s=20260707; t=1797707780; x=1798312580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NqTKi9/FtLDg+qADSWPKrpe20SUN2H6JAlRPhcTdMaU=;
        b=djiEBZ5Vhrr7QVqrud8K4KyXAMQz638hTt+rIz+nOg5j0XRCcf4Wn+c8EsNTumht/w
         rNJYCicqjKXrDzMxuP/Mwn4CCHTNwpaEioJpP6NJcQr6XSnYZhaTZax6SOIrkXQGH7wR
         bNA3MjrTOpeQQQb3JPeHLt6aIK+n3uN3Zb9ZWIdhtvuV5sJJxteC/IiZnwjyXBBjMA4g
         LSAyPFS8YEzK9OVestBr0smNFeS7Yu8PQagq3NaZXhNq8CCs0ktfPDxUbDOxvIVlbdHq
         zd4v1aHdh96Goiq9/e1rxZpOOW31eecjxjMspqF0D5GsWfrnvHNeLyg3hxsplUW1/8Cc
         gE9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797707780; x=1798312580;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NqTKi9/FtLDg+qADSWPKrpe20SUN2H6JAlRPhcTdMaU=;
        b=KWYFM1ln8fqIoxP1Y6AajWSIB/XgmTrFgjloIAxWRh93wdqpq5jk6RsHIg1ww8vQ11
         Oeqy7b8JHKhe2K66bcIQwlCL0R3ZMwUr9Tfm2fg+zzvKJgrUg58QjnrhwkKzJ10E215E
         RBSP+BYsms12raflMfFFu7prhHEcpLHK2LzChuOoyLkUsielXZw3zjHImet2TxARKkDo
         dyr5N2RcsTG68dfV2EMJ/wQGuxGLy7GwtpaAthN9w0bVGvj7matilK4HgNxqv5e8+ueb
         JTOGmiKph7ty4QiWElAPzzsRqwr3AVuMZsjVLctTEeIoyvnWcuUREOujH+Gafy232du9
         Nt/A==
X-Forwarded-Encrypted: i=1; AL+hErGVQIlqn/TArAYdi9HNXPjKTYJ8JNdcrULNOO3R6vtOmnE7xUML7fX+2+B/VA+E3vUJQF3YgZI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/1lYwJf5oVb+nOI+Aajr38oaMLvgYkoX+NYL1ZkL7ITyb4OLq
	+St/8YWbhUv/l1PrpTPEsveT458CbAsQUeMHy+cIw+DkRwazDDB2w/b/NQvjp/kLXqRK
X-Gm-Gg: AZFdTZfWHhc+Z6MmaqniMgdUyfflCFTug7Nq9Nk9KQNKoAGeSkXsAMpq/V3ySN2oPzo
	UBIo52M8031vP6Bx6kIYv535egv34LCroUmrNzzcLnJE2Y+SSg1/oPagN9XR1GK/ET68tZ7Fh05
	/FQiohMn3NGhcqXvA1BA0vlUwCYJwHTVSlz8gSCxTOQ+0L9llw21ouuI0zA04sDaqgDcGk6vNl/
	McXKLsDnqeoUo5xtD7dzYlwYF/A8eYkFcf7IJBuE2YVv6GOvvZlnnG1vNDrbstVikZyIiNkMKt8
	jIw1dK4IpWKwlR5tMjPiNo5lPWeEabEerBAY6jcYP49BtayYh0w6INXQcc6V+MSD9ZWmuo0ojzZ
	twktH/k1T/PzfU4Lcahw2LZBw4A7B7S3ukLs6vr85x046RYI0coA+jvkeY8QrEYm/jBhKJGCxmS
	IzmFVxk2kbTmY1KgjVEJvnpy5Qq3oUzAWx4JinDZy2qTix6e+sOSnBTVNGcQFXTYNoKt1P2ow+X
	d8X6+YvSqyKRjZmP3Kt8UsCH+XZkUxbjShJn2QRb2IX9BxFu0MtK2b/ayMou48AxEkP06TqX+GD
	MIk9Hu5phT9t8IyaOyvLOqDDTUULMoTE7FLr8PgiRxQPjaZuixgw
X-Received: by 2002:ad4:5cee:0:b0:921:11d5:cb93 with SMTP id 6a1803df08f44-9246edc1409mr56234656d6.4.1797707779645;
        Sat, 19 Dec 2026 11:16:19 -0800 (PST)
Received: from heapracer.io ([152.232.133.162])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92479c8e698sm10190016d6.39.2026.12.19.11.16.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:16:19 -0800 (PST)
From: Xin Yi Hsu <xy@heapracer.io>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net/sched: taprio: start newly created qdisc deactivated
Date: Sat, 19 Dec 2026 19:16:18 +0000
Message-ID: <20261219191618.163132-1-xy@heapracer.io>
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
Content-Transfer-Encoding: 7bit

A newly allocated taprio qdisc starts with __QDISC_STATE_DEACTIVATED
clear, yet taprio_init() calls taprio_change() which arms
q->advance_timer in software mode. Before the newly created qdisc is
first activated through transition_one_qdisc() -- during qdisc_create()
error unwind, while the device is down, or while the link has no
carrier -- advance_sched() can fire and call __netif_schedule(sch).
Because __QDISC_STATE_DEACTIVATED is not set, __netif_schedule() queues
the never-activated qdisc onto softnet_data::output_queue so
net_tx_action() runs qdisc_run(sch) -> taprio_dequeue() ->
taprio_dequeue_from_txq().

This causes use-after-free races on never-activated taprio instances:

- On a down device (where qdisc_graft() skips dev_deactivate()) or, by
  code inspection, on an UP device without carrier (where
  dev_deactivate_queue() only sees dev_queue->qdisc == &noop_qdisc) and
  during qdisc_create() error unwind, taprio_destroy() calls
  hrtimer_cancel(&q->advance_timer) and qdisc_synchronize(sch) before
  freeing q->qdiscs[]. Because net_tx_action() clears
  __QDISC_STATE_SCHED before calling qdisc_run(q), qdisc_synchronize()
  can return while taprio_dequeue_from_txq() is still walking
  q->qdiscs[], causing a KASAN slab-use-after-free (8-byte read in
  taprio_dequeue_from_txq+0x7e8/0x920 on kmalloc-2k q->qdiscs[]
  allocated by taprio_init() and freed by taprio_destroy()) and a
  subsequent NULL pointer dereference once q->qdiscs is cleared.

- By code inspection, on the same down or carrier-off paths,
  net_tx_action() -> taprio_dequeue() can also race with unlocked child
  replacement in taprio_graft() and unlocked child resets in
  taprio_reset() called from __qdisc_destroy().

Set __QDISC_STATE_DEACTIVATED on sch in taprio_init() before
taprio_change() can arm q->advance_timer, pairing with the
__QDISC_STATE_DEACTIVATED check in __netif_schedule() added by commit
d6f81fd6abe2 ("net: sched: prevent scheduling deactivated qdiscs").
Since taprio can only be attached as a root qdisc:

- In software and txtime-assist modes, taprio_attach() installs sch on
  dev_queue->qdisc_sleeping, so dev_activate() -> transition_one_qdisc()
  clears __QDISC_STATE_DEACTIVATED when publishing sch on
  dev_queue->qdisc, and dev_deactivate() sets it again before teardown.
- In full-offload mode, taprio_attach() bypasses sch and attaches the
  per-TXQ children directly; sch is never enqueued, dequeued, or
  scheduled by advance_timer, so leaving the bit set on the root is
  harmless while transition_one_qdisc() activates the children.

Discovery, validation, and testing:
This bug was discovered by an AI-assisted static/dynamic analysis
workflow (Kestrel) and reproduced on an unmodified Linux v7.4-rc7
kernel with KASAN enabled (no injected delays, kernel patches, or error
injection; 5/5 runs hit the slab-use-after-free via an unprivileged
user/network namespace reproducer on a 256-TXQ down dummy interface).
This patch was built with W=1 (0 warnings) on v7.4-rc7 with KASAN,
PROVE_LOCKING, DEBUG_MUTEXES, and DEBUG_ATOMIC_SLEEP enabled, and
verified in QEMU/KVM across 30 rounds of the private unprivileged userns
reproducer with no KASAN or lockdep warnings (tc-testing selftests were
not run).  The patch and changelog were drafted with AI assistance and
reviewed by the author.

Note for stable backports: this fix relies on commit d6f81fd6abe2
("net: sched: prevent scheduling deactivated qdiscs") in v7.1+.  Older
stable branches require that commit as a prerequisite or an equivalent
__QDISC_STATE_DEACTIVATED check in advance_sched().

Fixes: 5a781ccbd19e ("tc: Add support for configuring the taprio scheduler")
Cc: stable@vger.kernel.org # v7.1+
Signed-off-by: Xin Yi Hsu <xy@heapracer.io>
---
- Reproducer: An unprivileged (CLONE_NEWUSER|CLONE_NEWNET) reproducer
  is omitted per Documentation/process/security-bugs.rst and can be
  shared privately with maintainers upon request.
- Stable backport note: This fix relies on commit d6f81fd6abe2
  ("net: sched: prevent scheduling deactivated qdiscs") in v7.1+.
  Backporting to older stable branches requires cherry-picking
  d6f81fd6abe2 as a prerequisite or adding a corresponding
  __QDISC_STATE_DEACTIVATED check in advance_sched().
- AI disclosure (Documentation/process/generated-content.rst):
  Bug discovery and reproducer development used Kestrel (AI-assisted
  static/dynamic kernel auditing); patch lifecycle analysis and commit
  message drafting were assisted by LLM code review.

 net/sched/sch_taprio.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
index 79c00be6358b..2a1d0af6b247 100644
--- a/net/sched/sch_taprio.c
+++ b/net/sched/sch_taprio.c
@@ -2157,6 +2157,15 @@ static int taprio_init(struct Qdisc *sch, struct nlattr *opt,
 
 	taprio_detect_broken_mqprio(q);
 
+	/* Start deactivated so advance_sched() cannot schedule a
+	 * never-activated root via __netif_schedule(). In software and
+	 * txtime-assist modes, dev_activate() -> transition_one_qdisc()
+	 * clears the bit when publishing the root on the TX queues; in
+	 * full-offload mode the root is bypassed and advance_timer is
+	 * never armed, so leaving the bit set on the root is harmless.
+	 */
+	set_bit(__QDISC_STATE_DEACTIVATED, &sch->state);
+
 	return taprio_change(sch, opt, extack);
 }
 
