Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936307;
	b=bnBnqMqBxKoPea8/yOJLxlPwJNJed3Vn1p/C8UhoED0o7JpjJP5g8kxxnDetp+8IXl1+
	 cIBTo+WiZgRDuGI8HnS4jTlFpdocE6zCnrz7SAvtWyERNo5HXkXTELOZr8rAV0Bd5F8KY
	 wJa+Lb2Q0P+5MtdaCtO19KaIlDvNUHhwWAeQ4LFr/0tqozEh+7636dGO8DpcEGFQ13JZF
	 T8+/XSEPKFom0K1acCPf7UsNSNKRYJ9uq+ObQW0CHaiMdqtnc80z1rzvppEFGWDlVKhjH
	 bs3rOej5hvNbq9lwlhdyN6hgoJ0+Id05vMhKK0E+txkRfR1ZgPrf1+RiJs1PQ5qChjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bMPFJ33pfNLgrkSkV6tks7LQ+LLwgmB81Ez7m6XlMhg=;
	b=5PGT9bVcEYGd2QD+RzKi0YcKLhUwDvigNceqxqbzyaLhTbRrImUscNY8ePWobd0og6wx
	 wYyGfriCVa6ozEPRLBWggryF/bkwnrqTn50abcPBRRxvrxnP1nuUYShxI+TRv/g5Vol6p
	 ASbXYfis0JuGFXvbf7SnCLKTVdTlZeQqtZkU8sO1GaqjhVELz2CLk5zMStXxPB3N4Ve5D
	 cAcoZUs1jivJ/yqjnc2A7QM682f7+RFqgnh/GNErXQimAn9FdYdNK/dHYY086pToGQDYr
	 xjcIGNf7Ju8zNWiQzEz5T3oUyP3sgP9UX/yuRD8KTxwkL5ZDm0WUi0rCCnp5czrY1dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="i9hhcZ8/";
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CCC7606A325
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CCC7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i9hhcZ8/
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c559cc3d4a9so41723166b.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796936305; x=1797541105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bMPFJ33pfNLgrkSkV6tks7LQ+LLwgmB81Ez7m6XlMhg=;
        b=i9hhcZ8/SCEyGuryGT/rIiaXvlo8FBxVo3Mnz4Tbz0++o2tGyWwFxfvO/qAqa6PJbE
         nPGI0F1j1uoE6FZfZb328vhXysmPBKvpP0HxKs8m5Fk+gL+vh9t6WueeaJ3sDznlWbBe
         yp9NkK1Tv+zofrsqLsg2kw+YM7RFLeaIqHZdsgUWU6EtTdST1kru5/n0VxuAYJ91Cr1Y
         WjDGM9SjAP5GP4yi7FYByb+o3JWTImNYHnV+/U/CplB/luH7oLP1V5zP82G3KRVZysUU
         ep65Gu/fBbm0oYzy4j0A7omdqTlKMiRyzumgwe5lmmsmDRFdk1pWdV4SJenNN+bwmGMM
         sNDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936305; x=1797541105;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bMPFJ33pfNLgrkSkV6tks7LQ+LLwgmB81Ez7m6XlMhg=;
        b=QcMxivFe4tDBVsV9dD6ibbu6LTNtWEl6KaqrZbhouD9Z8MY72WZRrIEkPhKS6m4zsj
         9ZnB5PvavKMhgsF2GHtNuzYlHQtF3jSM7VCEusj/Izx+lclUp9H/ttJq/INMEB7/TXJq
         JjNovvBngOOkz1C+EkIPUw+gnZNtvn8jTU8eBrB4fldOGWb+Kn+glFNupvrvPuSo9lJ5
         bhfqU8BhyBaj18jNXGSyM9vVQM6blge4KUr3X5fW7iWdcXDn2dmFBCfPRSoqPrGIXq6H
         3ZCcmKf0PMwJaYnFeivNLlhOH/PF+qVXz+mJiQt9TYjG+IjyLebO+CteXQtRNGi2EU3u
         lLsw==
X-Gm-Message-State: AB4q+uFrqfSo2npTLnGTwZ7vqKy87gmkRH1QxajEEvN+mUg6a67tD/qy
	vTz91Gje+1xbZ7VgW17JOSiPev/RQXi2SoK1vAOWTYHalAuKJPlGNkKTAJqRhRXb
X-Gm-Gg: AZFdTZfSozDW3HhnwLYHl61Q2BKNTpUhXZzOcswnlrHcnWzXc6Je4CyMwLjxoN2MyvY
	dbyKlbcPcViM9olWnfxLfWFYlE/hCqb9JBwdhTy7mJP5kvW7MZ3N0TjKAQgojAW5FOQqspZyM03
	ZRs5XwuNoMpAu9CI4+IlJI5rUEm9A7kKi9jJWJmLm5StBqsUPYRpCHU5kjGHEcQo4svJmVkwjmH
	mhOlxzTVYRKM8UM1D/U9EnqpVJMEytVBRGfatLZiEICXhM1plyC5kMvxR1QhdcAwQ5DkWH7N0AC
	aZWGRADT8bv8HuH6fo0lltC/KZQldwsFnTRvEou7QgvFyGmusPSXn3UzuLLevgSPYCXCZF9389e
	iJU0CQ39gT33/Knn3isEqzGXmqlY5v54DrNpd2uY8Nje9kpvyTQZ6Hr5YpaD6QMzsl7ag/6eQbG
	nmHNAZHs8EOhzcpgcQjzZfDxwkxmy0dW0K96pYBm6OsW1YeY+LqqmoPJRa6Fulzwgh2ZZo5/FO1
	30jqBH3LSLWoLptwKkLlnn/jyeLpwmSI+PeqSBPfF35vtMdYuVwQdDdgEZvHLn4S4K00aRJoRGE
	S/58UieM3IO0IDLboMoWO149YrfWbJjkgWxt6Z2p
X-Received: by 2002:a17:907:1b08:b0:c55:70c7:a1ad with SMTP id a640c23a62f3a-c55d1507535mr25886666b.36.1796936305288;
        Thu, 10 Dec 2026 12:58:25 -0800 (PST)
Received: from kordpc.lan ([2a13:e746:396c:c60c::8f9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950653sm12933166b.18.2026.12.10.12.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:58:24 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2 0/2] net: bcm4908_enet: fix filling the RX ring in open()
Date: Thu, 10 Dec 2026 21:58:20 +0100
Message-ID: <20261210205822.701768-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Two fixes for open() that the cover letter of the RX buffer series, now
in net-next, said would follow [1].

That series went to net-next, so these are sent there as well. Both
bugs are old: the first goes back to when the driver was added, the
second to its switch to build_skb(). The Sashiko AI review of v2 of my
earlier series "net: bcm4908_enet: TX ring and DMA fixes" reported
both, and I then checked them against the code. I have not seen either
of them happen in practice, and neither bug was reproduced.

Patch 1 makes open() return the error when the RX ring cannot be filled,
instead of going on and enabling the DMA with no descriptor ring set up.

Patch 2 makes open() fill the RX ring with netdev_alloc_frag(), as
Florian suggested, instead of calling napi_alloc_frag(), which is meant
for softirq context, with BH enabled.

Tested on an Archer AX6000 with OpenWrt and Linux 6.18.55, with the LAN
going through this driver, whose code differs from net-next with this
series only in one tree-wide change and two test-only module
parameters. With one of them making an RX buffer allocation in open()
fail, each of 10 attempts to bring the interface up failed with ENOMEM
and left no IRQ requested, and the attempt right after each of them,
with that parameter off, brought the interface up with each IRQ
requested once. 20 more down/up cycles brought it up every time, and
TCP ran at 941 Mbit/s in each direction before and after. The kernel
was built without lockdep, so for patch 2 this only shows that nothing
regressed.

Changes in v2:
- Patch 2: use netdev_alloc_frag() when open() fills the ring instead
  of disabling BH around the whole loop (Florian).
- Patch 1: unchanged, Reviewed-by added.
- Cover letter: how the bugs were found, as the netdev bot asked.

v1: https://lore.kernel.org/netdev/20261209152016.3293927-1-kudzo51@gmail.com/

[1] https://lore.kernel.org/netdev/20261202095611.156840-1-kudzo51@gmail.com/

Kordian Chmielewski (2):
  net: bcm4908_enet: fail open() when the RX ring cannot be filled
  net: bcm4908_enet: use netdev_alloc_frag() when open() fills the RX
    ring

 drivers/net/ethernet/broadcom/bcm4908_enet.c | 21 +++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)


base-commit: cfb957f319843eee290c167877e5ea7213de0680
-- 
2.56.1

