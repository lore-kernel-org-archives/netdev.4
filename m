Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866824;
	b=MdqdSIMvCau3vCQRCSyqg2RNkf/CdwjFKyBPzrnZB6lA8cpNjhx1/6DCplDmbKCaBb3G
	 ZQ6QBOQizjrXAnepSVYpbcijlAu/ROLyfo2aVF636kDiyDI7Lp4bvW4bS34QYeRZPndZk
	 AycxaHJJf3YArzmO7VrCuTwcJGJfmqp4zoLIDFVdCiuUROKc8fI3sDMkBrDZEPbUsSr1t
	 f3aMveZpAo7OwNJb+dzGk2W75Vakmc+hBAE+Vq41B2yVBUzgQOkAuZVk/b6q/TtWEv0XS
	 cQ1hxxZM3i6hfntM+FK6mvuwFhzGqanCTuhtvUNJo48Ul4zBgW6mug6L5zhGCw73KZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mjtjVOetSdKmjmiO8fNuJ4KbFkdxGKfXKQ6zSNeIn0M=;
	b=JW7YIaH5elefGxBL3Iq4RJ+iGJ1PMy1wc+yjw3ng9SsGucGl06mXy9DDSqzqO/TzVhCf
	 P6eYeCJ7y+8FbsCZT9Yq+c9VeX9sv3H6B+RPx4vmt4/jt7iEsoUNaJKDbC9kSd3NmNEey
	 DWOM1cLzQ2TUCT6qPncv6mBaH2PAjLXyLPtgZYnwLmQ2QrW4woXplkLoTm8KiIX55EBN/
	 1OVMCj3lV6LikN6uqlWub+QFQgRZza98mrNdh18wsOxwnvBOUVtaLvd+P/kYJ+8IiaCs2
	 n85wKaovKtWznyoUUmLTz4uJmFSnbG4mNytc7rAkqLYYSDjZ61qfQbMq3TorU3nsnsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dw1p4C+O;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD91606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:40:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BD91606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dw1p4C+O
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so89589b3a.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 17:40:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796866823; x=1797471623; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mjtjVOetSdKmjmiO8fNuJ4KbFkdxGKfXKQ6zSNeIn0M=;
        b=dw1p4C+OyT8d1mFpxobbLKYTCw6fYkjxLjx8+u6+8sHFYfxy2xKtLG5lLtObCBJ3x1
         AcOm+71F28kE13k8TZHqJ9OSM7kcaqWnPIsgz2GmKj021jBX4Hp9aUqFK7BdHslHei1q
         fS+c7mYFofvVW5qZekfZLTARYtkgPELiDRqVVcG8v29oPadPj0+NSabtPjtEzf6QlJYw
         t8dRDu/xoq2UxuyYOqjKHHtJmUAV67t3L21pcMhg1PtAO33qdYIZ/rf/pxBLQZ6h3xqh
         nAwmQX1patshhlB3+LceW84KucGM4s3MiplxN/e0XlIbuLU9vuNHw9BXD61MYHNw3NmB
         /opw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796866823; x=1797471623;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mjtjVOetSdKmjmiO8fNuJ4KbFkdxGKfXKQ6zSNeIn0M=;
        b=L0VVpEL1L+LcQI/F/8fCsTlrwn701PdxPZa9LAj+977lqLlzz04GfBTYA71B60kb/q
         HKr3b/5xIRVz0t1FwHTY/9Wj2ev9iyFW3fxe+yu5VZe8KuprwczE/6nqT/rMiBy+LvND
         VS2ftCaflTZ2tj7xG9w7cC58DdpqAJNoEcshmGWTIX/0oYNPIoes9Ov60QT6U/IniFOJ
         4TPI5R5kBiZAMG7SHGkfLhY7YMkwFPMxUG0Jz6xUYzxo/An/qFGZneZce9sEP/rm0toR
         yBK/trNSxy4TxycEKu8osnDBDFz1QmXNW9s3cxBXISGqkaW+52O+ChABkcPQOZepbeBn
         u4xA==
X-Gm-Message-State: AB4q+uHNkBqw3+PexGJ9hOqhN6tU4L+ZkloMBopRmJLndEjprDEMO+gf
	L4dza1KOM2Pplcl4wyNkXde714/ZS82sSHQndWH7X2g7JUYylkQJqD+nHrM8ZOWT2zxJYXCsB7H
	yGs/3Wpo=
X-Gm-Gg: AZFdTZcvOwTjdSpDpJKuNOhvGro/4NNVpPPruHwuD2zlsIbzjmpP3TvHMk4tJ8ML+E/
	9Mjvm4QwzXQ8KlG1biLh92bGzFNni+BKMxmUyxZFlpbE666RmNP/s63IX8cnvqfiTfDLQNoFQm+
	E4FRs9IOVPgJ4Fe3stY0nvrlHvGbF13LNJdIhIJMQfBB0pOS99ITMNeUQy1pjOeTfXqVK66Da5K
	UwBom6qOQFZiRdE4LlfG7KJ6V6hM9fjCjbdEQ/2G15tmo/Kkb+g4vAMD6DhoqxpKx7N1AF10wUa
	gJL+2MchDnu8omRzaZpnkZt6nT3Zn0xr7TDYHHx514JZ1zNVwroXlpNccMX+pxmiSp4AH+SLeB2
	jsfh1x5irAYHtfTsVwmjvVbM9Hnjjm7+bZ2rmrV2YCb/W5lYgJG3y13WVWpPLg6e+Dp0aUEhMVP
	jRO1pRSgOxqnotJRl2w3+CnIUwRZWJHCaj9LO0lJCzLYACSnDDUt31P/Ob7zjnx/QupJ8wmomoM
	/LtrbAS9NrmtSNkSRRmcCYsh+7i4mIcRFtaNPTKXm7Nna0G9MCLXF9Pb9WG22Dj2S74Nq4BGF5r
	bR3fookR03eEjSOtnkARx1z2xsu9wC784a5OZDR5
X-Received: by 2002:a17:90b:4d0f:b0:3b5:35eb:5e9d with SMTP id 98e67ed59e1d1-3b86f0fc9e6mr4887775a91.3.1796866823298;
        Wed, 09 Dec 2026 17:40:23 -0800 (PST)
Received: from localhost ([2a03:2880:2ff::])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89fffb973sm935695a91.0.2026.12.09.17.40.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:40:22 -0800 (PST)
From: Joe Damato <joe@dama.to>
To: netdev@vger.kernel.org,
	Michael Chan <michael.chan@broadcom.com>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>
Cc: Joe Damato <joe@dama.to>
Subject: [PATCH v2] bnxt_en: Re-arm the NQ after a netpoll poll
Date: Wed,  9 Dec 2026 17:40:19 -0800
Message-ID: <20261210014021.3601002-1-joe@dama.to>
X-Mailer: git-send-email 2.53.1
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

Since commit bde171e8b8ed ("bnxt_en: Acknowledge the NQ before
completing NAPI"), a poll that consumes NQ entries writes the NQ
doorbell without the arm bit, which disables the NQ interrupt.
napi_complete_done() returns false under netpoll, so the NQ is not
re-armed and nothing schedules the NAPI again, which can leave the NQ
interrupt disabled.

When the budget is 0 and the poll consumed NQ entries, write the NQ
doorbell with the arm bit. A poll that consumes nothing still writes no
doorbell, so netpoll does not arm an NQ that is meant to stay disarmed,
for example during busy polling.

I was unable to reproduce this on a BCM57504 (FW 238.1.138.6). This
issue was discovered by Sashiko while reviewing a patch similar to the
one under fixes. Inspection of the code, the Sashiko report, and a
comment from Broadcom suggest that this is indeed a bug.

With this patch applied, iperf3 and a netpoll stress test (netconsole
under load) run on the same device without TX timeouts or stalled rings.

Fixes: bde171e8b8ed ("bnxt_en: Acknowledge the NQ before completing NAPI")
Reported-by: Sashiko <netdev-bot+sashiko@kernel.org>
Closes: https://lore.kernel.org/netdev/179650142046.3148.16138117899076184982@kernel.org/
Link: https://lore.kernel.org/netdev/CACKFLi=kCau+yvw9aSoEwyCYbbDG9bgCKSWRnJPSEAujg-ZxHA@mail.gmail.com/
Signed-off-by: Joe Damato <joe@dama.to>
---

Notes:
    v2:
      - Only arm the NQ when the budget 0 poll consumed NQ entries, instead
        of on every budget 0 poll (Sashiko, Michael)
      - Drop the Reviewed-by tags from Björn and Michael, since the change
        is different from v1
    
    v1: https://lore.kernel.org/netdev/20261207223627.1713589-1-joe@dama.to/

 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index a69c8eb94063..57ab8f1a688f 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -3425,7 +3425,10 @@ static int bnxt_poll_p5(struct napi_struct *napi, int budget)
 			 */
 			if (raw_cons != cpr->cp_raw_cons) {
 				cpr->cp_raw_cons = raw_cons;
-				BNXT_DB_NQ_P5(&cpr->cp_db, raw_cons);
+				if (budget)
+					BNXT_DB_NQ_P5(&cpr->cp_db, raw_cons);
+				else
+					BNXT_DB_NQ_ARM_P5(&cpr->cp_db, raw_cons);
 			}
 			if (napi_complete_done(napi, work_done))
 				BNXT_DB_NQ_ARM_P5(&cpr->cp_db,

base-commit: 39938b43216c6b673630304413616042d6cced3f
-- 
2.53.1-Meta

