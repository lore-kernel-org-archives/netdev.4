Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796555344;
	b=M8dVuUboF2OgSXTljPmNN9skFLn/s2Pxmnvc+/nZIdsYO9OnmIimT+a6jMlMXFB4Gk/n
	 +DTZQ8pA+/aEq9UJt15/AMhiABEP1ob8OMQm89Mrl19GOG8bhGMnL2x55hFxAAidaAWBM
	 cgi6REAsgVnyIprcRk0zGfQcc+hc2dp1kh2YZTAjpkMYthih84nfs9JFIvtZX6E++vv83
	 32fQ+3VxotIgy81gs4iPEHNW6Sv2ggvtPRBjrS2IHSurDFbz+uQk72zIm/ZCY7qzHPPEM
	 x73dEelPvEaKhtyzxe/dZY7d88TNUpSx52NFE/p3EHXyy9IX83O1EMGFxHLN2p06Y2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555344;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version;
	bh=9kee8Wc51DHqYnqZNvWCqf+okEQxu4W0NKpvEH6dccE=;
	b=yfjRZVe7v2xOFJkwD7vg1V5EzrTy+nRMR5VUcjiu4gPojSTd58ohawGZ3FXqOLWCB9OR
	 Bv/O9zXuf9mceR7E+4fyalrYNdQ69gc6PVUSbclt3n9VKVEdVuPJ+l/ew6CueSTtKzNij
	 +/vXMBbrMXOep7rIcwwUPFcv3JY1Rd7LRCyLycvFNg67N3wWkyJWCCq+oWay8fmWSXmr8
	 AfR51mdx4iKlD6Nj5Mv98yMXXJ8UVzJG5uXjRSQa9EtvwDCBi8wNDaEyjNbg0xxum8U+6
	 Ul7Mji94uOyDuTzbvpGENsosZekcIrJfjluuSnvb8Lln67qoMUd0IR9RqTREII69mQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=T7y7fS7I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BED9606A321
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 11:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BED9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=T7y7fS7I
Received: from pps.filterd (m0528007.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6AJ6q5214047
	for <netdev@vger.kernel.org>; Sun, 6 Dec 2026 03:09:02 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=9kee8Wc51DHqYnqZNvWCqf+okEQxu4W0NKpvE
	H6dccE=; b=T7y7fS7IbvHXyRgkkfK4j+UFMG1tLoUZoLMrs8Ftf6pBKL4COWUeN
	RyAprFr6YAY2j6r2FLhj+neUh8L3VQt9uxbEf38felCCY7MSrl3ppAFbOBWp3vnt
	2xy+2iNTkAghwkp2BI4hjyfAySGoJ99vuI6fjdMSsoNf6wAb4y6UPa7wATNPk5MA
	s44KQia/beegEBSNf7lbYTPUp9neyvuCAC+JEY/SvICY1VwVY61JGBxAIaJlR0MN
	MZS3pIfE4hm9XNQ7AfcTJkoTEIivjo9KOvfd9GPhHTH1nmf7it8EqqeAciFDZP3d
	Z/gvetoVmX8ur2ZJ13cWP5hNVk7ycaiQg==
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jc9ytcunq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 03:09:02 -0800 (PST)
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6b8b0fffdb9so1746208a12.2
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 03:09:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796555341; cv=none;
        d=google.com; s=arc-20260327;
        b=JjUMUFhKOTzR9/NSV9dMcQAz6XW/8uaZj+WXuweca1zkIu2AgSJ8+lzwKT6tYnf10p
         z8uCvdDi8mprerNWSQTgdOCMsSDRFW2GhoC8MIvqjH1CbOdXXp2BGHFcrNQaATx1HxKm
         ao+83UHRPA7JTNYpsp/FCfD2t48beQz8z2TbKYLJKONPT6eY0pg557erVFwawqUKgLBF
         efHq+HP/+xBnMHT+gMmkOc1TiyTAv20u17NNqXrUjV65fQCpEBF8FuPho4aROOJ7WP5w
         aLf1Ine/7w7/eoS50J5FMwLDFIQ6nDuseEAtPpsOk8CLQuKm7ri0zDhPmHhFSQls2pPW
         5BuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=9kee8Wc51DHqYnqZNvWCqf+okEQxu4W0NKpvEH6dccE=;
        fh=lxTTV0GEWgafB/uTSCZOTIVqGc9tEd2BLVcwnvwrV6k=;
        b=WzfLUv1L+AmSY/dPWAD869k79tM7iOLA7d7J4R2d1Rt1xUM3RF1Oqc8VL9q2NT0xOp
         0SO1K58rezhQu6t7YKTZaj8fIC64A4PqOzpOmlZVm8aKnARt9JwDeEIdPtAJWYG30meZ
         FKW2gMETu7fFLQimDrmI2gXh5wLF9JvVp1+uKo2s+nkA50QZbY6jlg0l0KDnPwfMFsdx
         N7SM4C9el90pu2lPj+FefqWh2cVST4OlQfsrGWq3wHIQ7JPNdtlKqqMwSk+iegy2YL3k
         fJFxZB0fggRd1La7wLYYO/tf0WQBjF9zm8hICo6oynwGNeAKmFaF8SZW0jA8Ao53hi5T
         Q7Hw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796555341; x=1797160141;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9kee8Wc51DHqYnqZNvWCqf+okEQxu4W0NKpvEH6dccE=;
        b=s3HTYz9q+BIwxrAQq02mxCGh9Trr8OdsW8ZiGQM5q1qsYCawH98vUTyUUMkdahySCS
         /Vee7oRjFAWXqOqf4Y8weLkrA9TI27XKh6N/L5qDOq8oB1u84u9oIdOPzha00yFgzHF7
         sS4m1fmlpXseeJg+q5ANl7sL8El8VUx/38C/+mD0caiNlYU2HPF0LXpVzBCylzBlyWSs
         S9aPJyvBD951sWkRpi+WopilcXgzEMBanbibzBa3Klb8MH+vMQnRcb9NzoT33aXwERfy
         uFQiflHuvc4xiGl+PmJgiQFC0IPULMNNaPYJ5+o7VXAT6i9jeuaeCGyI4YZ3yFZ/gP0h
         3/GQ==
X-Gm-Message-State: AB4q+uGXyiiywmNzeBm3rikmZT8Hi5HgWzDxQN2BHMJHZoESdZfpSVvl
	/A5hoO/EJHJeXLfjJGnpR9WFU1LRAjrQYCSosslZqx2bOgN34MF20jE4sODdqNr5xHDXXySFIfB
	JkxhzO/8SrG2OA85dpwPWfqZyywejwlJReDF1xs8wBM77kw+S4IYHZSPBcrVjMm7N2kjuoGyqZ+
	LjwE7nSkPrYc4+nCkFcMhBSCZp9VPMUTQ=
X-Gm-Gg: AZFdTZdpinRu5qZ3aRMyh72JKxcAfoUrKqQsE0Mqlau4qtvVA0jn367TRV7+dPFBho7
	LgxneymIjNoeAMc7948lgQD0RndrM28ycyZm9eP7niBCqbaRQ7efUldjgK7EMq5fWIZ4hKji+3e
	4QiiXYWl+xyDHfPMXcF4CfKh7/lau9fDpw4XbQum3sMOdVIIRK6+S9PlZR
X-Received: by 2002:a05:6402:c9e5:b0:6ba:56e9:2980 with SMTP id 4fb4d7f45d1cf-6bcc0c63ae6mr3919457a12.23.1796555341006;
        Sun, 06 Dec 2026 03:09:01 -0800 (PST)
X-Received: by 2002:a05:6402:c9e5:b0:6ba:56e9:2980 with SMTP id
 4fb4d7f45d1cf-6bcc0c63ae6mr3919444a12.23.1796555340557; Sun, 06 Dec 2026
 03:09:00 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205012134.1218271-1-tahsin@meta.com> <179652321690.3148.12264992033294773363@kernel.org>
In-Reply-To: <179652321690.3148.12264992033294773363@kernel.org>
From: Tahsin Erdogan <tahsin@meta.com>
Date: Sun, 6 Dec 2026 03:08:48 -0800
X-Gm-Features: Aa3M54pmobJSa4QyqqbBGN08OegqVckD-wJT2Sxu4zRSncHLS-pSBeRe2QTDEwg
Message-ID: <CAC06M+WnY-a7B4zrV5BUkE0h-kWiDg5_RB-gbx7-5cxfd-RXTQ@mail.gmail.com>
Subject: Re: [PATCH net] tcp: fix scheduler starvation in tcp_sendmsg_locked()
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, edumazet@kernel.org, ncardwell@google.com,
        kuniyu@google.com, davem@davemloft.net, kuba@kernel.org,
        pabeni@redhat.com, willemb@google.com, horms@kernel.org,
        sgzhang@google.com, joe@dama.to, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX/nAI2rL3OqR+
 ddwpP5EAYSAIqkFFUQTrqk3g+P8nHAaYYbFHszorueW3vRJ1UUs64VDaJfEqa9UKRHLs/Mi8V7V
 aABuUKDqvHPGG3bHq6GITB4AWOb6zSY=
X-Authority-Analysis: v=2.4 cv=R7aWitRX c=1 sm=1 tr=0 ts=6b15424e cx=c_pps
 a=9KvDgq78n9V61H3VJbnhTw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=4h92JMTCafKA-fb_NiOh:22
 a=VwQbUJbxAAAA:8 a=Cudo12gxexuBH8o-OpUA:9 a=QEXdDO2ut3YA:10
 a=j5kO0B45gQVIxiUYEfTy:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfXxUtva0sghfVz
 qVYPfou8SGZDhovrC5RUm7c2BRGzdwlDPwEk9MWxQtiEvAO0Hr/umEtjWiSQjJSkY6ipOVvvAwL
 HZE0tAFSVaPAz8yaWSWr2IH0SW02EwFI5wYU/xDI4VJLTARXcHgCwuFzGYVfUUfWwUfMi2nuGTU
 jiDZ5xuDlpJA3gXauCHMrRiMW/bCzIm7AsiDYdia6OoiFPir0rbr/MXbpr3zXwaq6Dw8JwOEwNn
 JLzqJi6QEleghUcsYAIj2l685OVrf0vZLS76eKWcxQ/oLm+jMhAFsAhF53pomfHdEEztujQh6yr
 Y4X/LBOw4llBR4nK09MMylVXXzYi9V9LDf/AhmxJva1GsA/DO8zdKBcPi8KkdKBT9ebDhjkwLih
 Y6r4T4da+pVAIU3tvmSVOl6KwObfD40E66CSMAU0/sU97Tzlo2nOa6e2Eb3jJ4IRjxuKQJN+gF+
 xwHzOgIep8ezg3yDXuA==
X-Proofpoint-ORIG-GUID: Y7XYxHuS-hR9m9uf0KtYT8se4pKFhE1e
X-Proofpoint-GUID: Y7XYxHuS-hR9m9uf0KtYT8se4pKFhE1e
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01

On Sat, Dec 5, 2026 at 6:13=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
> [Severity: High]
>
> Is tcp_sendmsg_locked() always called from a context that can sleep? This
> cond_resched() now runs every time process_backlog reaches 16, even when
> sk_flush_backlog() found no backlog.
>
> Some in-tree callers seem to reach tcp_sendmsg_locked() with BH disabled.

This is a good catch. tcp_sendmsg_locked() can be called with BH disabled,
so calling cond_resched() there is not always safe. In v2, I removed that
call and instead updated the existing rescheduling policy in
__release_sock(), where the socket spinlock has been released and bottom
halves are enabled.

> Would it be safer to call cond_resched() only when sk_flush_backlog()
> returned true, or to move it into __sk_flush_backlog() after the unlock?

Conditioning the call in tcp_sendmsg_locked() would avoid the atomic-contex=
t
issue, but would leave the same scheduling gap for other backlog-draining
callers. I chose __release_sock() rather than __sk_flush_backlog() because
it has the actual number of processed SKBs and already contains a safe
cond_resched() call site. The new accounting guarantees at least one call
for every non-empty invocation and spaces subsequent calls 16 SKBs apart.

> [Severity: Medium]
>
> The patch only changes one caller, tcp_sendmsg_locked(). Do other loops
> that flush the backlog repeatedly still have the same gap?
>
> Putting the cond_resched() in __sk_flush_backlog() after spin_unlock_bh()
> would cover all of these callers. Could the commit message explain why a
> fix in only this caller was chosen?

Yes, other callers can encounter the same lack of a guaranteed scheduling
point. This is why v2 applies the fix in __release_sock() rather than only
in tcp_sendmsg_locked(). The commit message now describes the new policy
and its placement.

I will send v2 as a new thread.

pw-bot: cr
