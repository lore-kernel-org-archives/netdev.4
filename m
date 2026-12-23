Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797989046;
	b=yyKJz/rfbcV+B9AJijoAXK7X1zIpm7T/KMWVOBNVp3OqFcyxb6VGmBlMk82CS6yeYUoD
	 wIYVm95Eqo67Ja3b2xaRiKRZB0wQuy6cOiRNkXhpZgX/4LZa2Rx3E1PumY5SHl81JgX27
	 YeCZs0p2nL0hVxoFWOsrrEzTiH0asLfHDo3m+d8TKjxzGQRoO+amlQGX9ILqAx6bxEOWE
	 LPntBy6WqDeS7JkwJlFhuFkWq/LEejKDCAQ6NvPmGFqZfzx2hqTRitxv2xreMUFw/WCGa
	 aqmPp/5UFhPNN/3ZBQWs+96DTFXmoVbk41cev/A6jOvVF2yUJlArBiBQ+FKRvyZT/5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797989046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=uuXHcs9xecesG8qjN8nL4uRi+OHBXCA+12s11S3lcXo=;
	b=Fo8b/5BL6PNAmy4aco9hHFYPZL0l9rSz4yN5/sfgmHcv7bEiZhDaAHwxO6HAtbzwLDlR
	 0WX394GXfb2gGdj41iyWzyea90j/D9E8YDvkpigd1QCIBl8unZBjpLg4Uqu/ToqUsD/sm
	 GVZHLuU2UqYNZ4ZNbYCcsBBUwTeB6RCg1/fvnNnH3KO9chPtxlvyTfHMjnnkw0FRPdMtT
	 Kxh4NbcbwBD/p69lXKuLtMXcoSVetAd2ENAEx7/X/S1kmZB4sOQXk5Nd28lOBabFvW6t6
	 ZTjhQ9RGOTbJIp1tEXl30S8BmB25cJh+zl66WPKRp5FctxDnsNNDWaQ826CoOaobTlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MFadk+Ri;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B235C606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 01:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B235C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MFadk+Ri
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4b37620eb73so1456144b6e.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:24:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797989044; x=1798593844; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uuXHcs9xecesG8qjN8nL4uRi+OHBXCA+12s11S3lcXo=;
        b=MFadk+Ri7hYlaeLcUcf37egWFCik8I3rvzjeoL8KPvfl+0vht1zEd04RWDUK1XKEgs
         j/JQkDkpvdoIznwMNf9rDr+Flet5iNK+kON36SzshrKXXM2uKVXGUYI+plBBjTloP28x
         5JMxrGQwzTM/oCFhNRK3RTBsvOJhfEnEWAOZSOzXoeXzpo5D7uhd0rIr0xSz8utfYVxt
         mIDu4X4gE4+ga05gzKSaIQjiCyt6Ey7ZtZ7g+s+O0/eff5cpJvBJ/NsIqIGM+rUzbaVq
         ZVEWB/9LSdAUYr0G4+xXlT1LeHZFEPuccdY3q0/C2xfFowSydQvwE1PN1G1gML39lEk0
         ue7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797989044; x=1798593844;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uuXHcs9xecesG8qjN8nL4uRi+OHBXCA+12s11S3lcXo=;
        b=S4GmUzsbSiSp7rdPpX2mi5sxjiwo1jpEMWw+iS7kynHTYJsx4Q6B44zTI+zJ0Jw9b9
         e+7Ew3F8fB6EAxRX5GY6iYtEyLfCbETdBfJsQtJo2EwbcU1SSvePuuplWSULd2XwlGmT
         ez0/isD+k1Ldd7ztwwEnf4qF6kHkhLdeHAHkmf3iV2hYKRQCGGz5IE58554jJ04z4vr6
         1hrTtGlVq8te4ZlYLySGt9KSs/U/01b8cPpexW04+KKXjgpxqoR38B54YBwPYx/t+Z2r
         gmKDrQlXZrkPXCmIwadh6LuxFXJktnJ3Xodw7I0VuV/QVF9PMLBkWs91tPmrLD0mj5uI
         MDAg==
X-Forwarded-Encrypted: i=1; AL+hErGEbF30TGnwIX9wfqI1e2Q8FPAX1hjue8L1Jw5Hza4spd8fTBSfhMulebcAGfrzl+pqbZuEo1c=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9h+/YPDs9CumRBFDOFlLaBkovZm90LxyWLOao/Vnf94TzvoO1
	N2JrgYgB41W3w2M/nZFtWn2oPJhx8nu72YFAXg4qo8pXbnO2/EzME4H6sZTVt/5+6x8pbkeeP2H
	Ge9x5KVsMtu0rQmMcIrBlkZvROc5Y4A==
X-Received: from iowa11.prod.google.com ([2002:a05:6602:148b:b0:9ee:3fdf:1dc])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:5195:b0:573:f2e:2c17 with SMTP id 5614622812f47-589a376b30fmr3466981b6e.45.1797989044463;
 Tue, 22 Dec 2026 17:24:04 -0800 (PST)
Date: Wed, 23 Dec 2026 01:24:03 +0000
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
Message-ID: <20261223012403.3843534-1-zhenwenliang@google.com>
Subject: [PATCH net] sctp: wake all asoc waiters when the association is freed
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-sctp@vger.kernel.org, netdev@vger.kernel.org
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, Xin Long <lucien.xin@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Senders blocked in sctp_wait_for_sndbuf() sleep exclusively on
asoc->wait. When the peer aborts, sctp_cmd_new_state() wakes only one of
them, and sctp_association_free() then removes the asoc from ep->asocs,
so the write space wakeups from sctp_wfree() no longer reach it. The
other senders sleep until a signal arrives.

Wake all waiters in sctp_association_free(), once base.dead is set.

Reproduced on next-20261217 as an unprivileged user: two threads send on
one association until the send buffer is full, then the peer aborts. One
send() returns -ESRCH and the other stays blocked (9 of 9 runs). With
this patch both return (0 of 9).

This problem was found with AI-assisted search for siblings of recent
fixes; I have reviewed the analysis and the patch.

Fixes: 52c35befb69b ("net: sctp: wake up all assocs if sndbuf policy is per socket")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
sctp_wait_for_connect() sleeps on the same queue and gets the same
wakeup; the reproducer only exercises sctp_wait_for_sndbuf().

 net/sctp/associola.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/sctp/associola.c b/net/sctp/associola.c
--- a/net/sctp/associola.c
+++ b/net/sctp/associola.c
@@ -336,6 +336,13 @@ void sctp_association_free(struct sctp_association *asoc)
 	 */
 	asoc->base.dead = true;
 
+	/* Waiters in sctp_wait_for_sndbuf() and sctp_wait_for_connect()
+	 * sleep exclusively on asoc->wait.  The asoc is no longer on
+	 * ep->asocs, so sctp_write_space() will never reach them: wake
+	 * them all so they see base.dead.
+	 */
+	wake_up_interruptible_all(&asoc->wait);
+
 	/* Dispose of any data lying around in the outqueue. */
 	sctp_outq_free(&asoc->outqueue);
 
