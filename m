Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440465;
	b=hvh5x/8M9zTI3UZH/W8PlF2xlxXB8qPYfRgnMmQSldXEtJtsZUQ4q+EhcR2ZHPpXOBCX
	 LkkzZloG9LjwtgxFP/KNdExGxoSWY4kk9u7r2/x0RFS3V0yyhMVsi5mVlijZb5qwKodYY
	 R3mJ3UNbiZS4fpjHZ1cdF28zM8apb2+h3vuo1KK2HuJXqBH2UUOG7t84PataB9LkapVSV
	 s8FDhh560V6ZfCq98Fzocgm24aaBN+b8lgXsxrhzqeZu/+FTrhv7IIHu2zF17oLfW8RaN
	 wzAUQUKGnc6Djrdn/tlzMLtQCl8hMAofPYpIcMtc6ZJ6ZuDRL4mVThXRXtil0nt4Hjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440465;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ML9eU7cp44qZzq5fBMKtcFJGYm13pGLDuSCwNJNZpvs=;
	b=Jby7SLSiH8U0aZyr4NNIKQ6a8KVZyaRuYZUVLf5neX2xHnzYV6QnUyyqxWl8seXgLq+9
	 G+fzRBipqtVOAUSRwnm7yWTxdAHzer4aAOgD1fABH/TRR7FyGizF16GhPk7nU4EpiHuGJ
	 PB8ghvHqdqaq2jXUcZqXsJ/LmlBCY6Ix9oChr+zvW8uwTCAJrLrwOiaqC8w79dMQgbfa9
	 Wrt4ez2aEpiQr3IDc4LImsw87ZUjn0qs6YRuKw/6arYpYLCA+nILWPdePqJ4umLW3LFG2
	 JNLMOjUs5GisfobORn7Y5NGLcgWLK6AAvM3bVT1Fiq0+mbwtmRCPETW1OwIzKAc7mig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=cqWMpSTp;
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 901C2606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 06:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 901C2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=cqWMpSTp
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798440456; h=From:To:Subject:Date:Message-Id:MIME-Version:Content-Type;
	bh=ML9eU7cp44qZzq5fBMKtcFJGYm13pGLDuSCwNJNZpvs=;
	b=cqWMpSTpWfwdu8ZhudXlPy8HzbupXsizgasJcaMVKym7rkEPOvygsLCoTrW2US4BC/NU5cZ+rGiuglxAYsplPv2HjbnkUb9vfoKNf/wYRo4sOPNY+gW/DsRU4P+xnHu86/ryFSKFta6uFQnyVSuFzaB6tB1RvUgd00JvneinnA4=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R451e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=zoutao@linux.alibaba.com;NM=1;PH=DS;RN=3;SR=0;TI=SMTPD_---0XIqce.._1798440454;
Received: from localhost.localdomain(mailfrom:zoutao@linux.alibaba.com fp:SMTPD_---0XIqce.._1798440454 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 28 Dec 2026 14:47:35 +0800
From: Tao Zou <zoutao@linux.alibaba.com>
To: netdev@vger.kernel.org
Cc: Tao Zou <zoutao@linux.alibaba.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>
Subject: Re: [PATCH 0/1] tcp_bbr: fix a connection stuck forever in PROBE_RTT
Date: Mon, 28 Dec 2026 14:47:33 +0800
Message-Id: <20261228144711.resend-zoutao@linux.alibaba.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <8ea9d58c-5e01-46f6-99f8-d3c874fb6b71@linux.dev>
References: <20261225062035.28489-2-zoutao@linux.alibaba.com> <8ea9d58c-5e01-46f6-99f8-d3c874fb6b71@linux.dev>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Resending with the list in To; my earlier copy of this reply went
 to Jiayuan off-list only.]

On 2026-12-25, Jiayuan Chen wrote:
> Not forever, after() becomes true again once the delta wraps past 2^32.

You are right, thanks. The wrong answer lasts up to 2^31 jiffies
(24.8 days with HZ=1000), not forever. v2 fixes the wording.

> This is overkill. Please see how PLB does it: [...] It handles the
> wrap with one more before() check, can we do the same here and keep
> the stamp u32?

Yes, that works. v2 keeps probe_rtt_done_stamp u32 and adds the same
kind of check: a valid stamp is never more than bbr_probe_rtt_mode_ms
in the future, so a stamp further in the future than that is treated
as expired.

The same approach also works for min_rtt_stamp, which v1 only
described in the cover letter: it is always set to the current
tcp_jiffies32, so a stamp that appears to be in the future is stale.
v2 adds that as a second patch.

v2 is here:
https://lore.kernel.org/netdev/20261228134353.v2.1-zoutao@linux.alibaba.com/

-- 
2.39.5 (Apple Git-154)
