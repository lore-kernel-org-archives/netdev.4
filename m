Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683088;
	b=D0CbWdGszZIaR+Kiqr2n5L8YivQt9HyvfVgYQ+9gk+hkqKhks8Y1kz2SkoQ/QHzV1Ohs
	 z6UHPCzVyGGx52PKtzx+hPs97T7KKayfS1AiI+qUhsRP3N5fOXWQ1JGXcptsonoK5Uw/c
	 ksrrU4SBN0y770BOqhXcZuye7AtlAz3KwdXw1q7n4rupxMWh83sI0z8XHGgf9Fg7VbDT+
	 ZCq+gOuvr8Z4B/pdbOFCFOnLZTgbEbhNYMInGyz8cXvNqyYQ5nmx9dcMyuKXU85LjKTnQ
	 YShgUqkdPFZs5tqMBtuCKWXTOFXLw27pxtZoqe+k3JtX6vU1/Z5IX8T6a6w4ZC0ohDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VALqTEg2WWw6PjvfGHyHJauCl9ADyoazRYQTyHVDlTo=;
	b=ererjjbzH1SsdM2rT+Dby9XSNwlGHqeONojCrD2SHlU4gLYJiWasPavoQU/sev4f8kSQ
	 K1KJy0OrpdMnD7pJZHrE5USMOqlwnhbZDcN4Fdfw3uF775bbLk86GyHaO25WxJa6KziVY
	 n7a5xK49eLGjK97bkZfEtq8R8+g8TeFSRVRZ2nbXAUgXMFiTne6xGe63lQOMaL0I6GOdZ
	 80+uhYLs/rbDM9MByCKrjkfiOsXNwHPcz9WEpYAyEtWOWNleOSO8oQ+vGilyBo1w1v/Jl
	 t79xunlAh7Snv6YzO5xysMcQ3HhmZHt4vvFmkU2IkffpTO195Yxvaod+pN7rXjWnO7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Y52M6A85;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F291C606A32D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 22:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F291C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Y52M6A85
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f045b921caso26841295ad.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 14:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796683087; x=1797287887; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VALqTEg2WWw6PjvfGHyHJauCl9ADyoazRYQTyHVDlTo=;
        b=Y52M6A85Sfvwl4aeK6UBA+Z7xSm3q0nCa/XEc0UbJUe2eCaKnXK8+lXAL9HVoN0sK8
         0EVtDJ8lLiu55BWW0oQgLs2RUXjX2njy6qdmDMdoBphZylXiGxTIQLyqA53YIFKfUKvA
         mtpQplPaqO7Rl0AC53IMRlEFEjI3RirdF04ocMtxDOPi9dhtipRXGZXnE97DWDDA5rLB
         GMKtLTSikG8vLRWRpFWZBUQMkSMi+BBc8JhWJZf4sz9VcwwRgVVpsKQazNntOU9tMUGP
         76JZbrGHwAf5bL42N7FaUv6KFmWwfOj89CvRk6Nte+RyJzp5VRbst7Sri3Lh+f4hniQm
         0iSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796683087; x=1797287887;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VALqTEg2WWw6PjvfGHyHJauCl9ADyoazRYQTyHVDlTo=;
        b=KfJul+1ydfJqkU3VVM+SRr5sl1X8O3Mj8xICnasm1d9cZxlN63J0WzXIiSqdIpiEtD
         sqelliNGXqAbTB71FM36GxMWsRireiLDUelZjnTxNZeu/RNWDnThYzVmWPLfXs47VJSr
         3HY0UZvIthfB5rk/QaT2nnjfJkv9Uo1lWhWHaXylia93UoEpfqf83faTWjFCl4UDxrId
         MU9NG/URWtiKIMjlV1QQyb7D+c38eKXX39iWDJShYgqL5Cz0HUJ/qybZKtE/SuRt+es/
         Ylj/mJjJfUYCcir0PWisL+mHE2g2iGbeu4fVo3KuaflQLLTSigw4gqfTtYJcUXLX5zLQ
         zo/g==
X-Gm-Message-State: AB4q+uGwXgzmyCA1lHjZsBUghfJ1Rk2DP/v2GHuvOAIJHxCWwMmdTmVV
	OjTLwQJDvtNFAldF8lrfjqtc73mKa+lBC4uAjlqovT1+c7yeBbRjG5czdpu4qfzvmdNN/wxvbfy
	e4Fkp
X-Gm-Gg: AZFdTZfwwBQoSbpt3JZNk/hc0QlihXzCkNzMD3RKEy1BtOrVVgVZTOxHdtUnbxUc2Eu
	icKYKnulNxEMdbVJWoEfqHlJoIOO3sXOS1c9lcX7jfKAXvDU308+HOqRbsx3ZjA2WA8/oConRj6
	C8ui4cm4yKHdorb4F9NfgxLYaSPw8juNaiOm69FKp6d6oZDnFW0iUlyxBgdPUeV9RhMgFQcLjVr
	/QugyRd4oIozl9USaVMkc4X06+H1g5uM7Vs5YST+QRGPs15lBjkR4RVcD4Vtm++u4S9oqJ6/RfC
	Ub+Ll7tPBSIkqoTsHAUild0I4lzh2UliBH3CiXAZZZcBNRPQiYiJR1uhsUX17pLexfAozQK5Fiw
	nGPyJBKMGHplruG9VxAfE31Q4EFGuHb3B8cZWa9k3FjarfoPgU6F3WBJx1bNHrkSKXGLgWQXH5h
	YQnuKEY+LKicFe6BAoFyhFZN0iUrfHWQPMO54y34udw6BHCH7srJMRxo1/qav3gpnc2XdRHen1Y
	IBidAeOetgFl2ZiRzDrEz/xysGvUyJt+qjT/lH4kOsEGXjfPdAugojK7LXlJQHZTs0w02eL4U89
	7s0K0ejLqOxXzYGwrAkhZRcG37XuCml6nrJaNaOvi3Y=
X-Received: by 2002:a17:903:2acc:b0:2ef:de2a:3bae with SMTP id d9443c01a7336-2f1ba16e4e8mr115266395ad.30.1796683087309;
        Mon, 07 Dec 2026 14:38:07 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:52::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784d7b8sm55854515ad.10.2026.12.07.14.38.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:38:06 -0800 (PST)
From: Joe Damato <joe@dama.to>
To: netdev@vger.kernel.org,
	Michael Chan <michael.chan@broadcom.com>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>
Cc: Joe Damato <joe@dama.to>,
	Sashiko <netdev-bot+sashiko@kernel.org>
Subject: [PATCH net] bnxt_en: Re-arm the NQ after a netpoll poll
Date: Mon,  7 Dec 2026 14:36:26 -0800
Message-ID: <20261207223627.1713589-1-joe@dama.to>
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

Re-arm the NQ when the budget is 0.

As far as I am aware, this was never reproduced on real hardware. This
issue was discovered by Sashiko while reviewing a patch similar to the
one under fixes. Inspection of the code, the Sashiko report, and a
comment from Broadcom suggest that this is indeed a bug.

Fixes: bde171e8b8ed ("bnxt_en: Acknowledge the NQ before completing NAPI")
Reported-by: Sashiko <netdev-bot+sashiko@kernel.org>
Closes: https://lore.kernel.org/netdev/179650142046.3148.16138117899076184982@kernel.org/
Link: https://lore.kernel.org/netdev/CACKFLi=kCau+yvw9aSoEwyCYbbDG9bgCKSWRnJPSEAujg-ZxHA@mail.gmail.com/
Reviewed-by: Björn Töpel <bjorn@kernel.org>
Signed-off-by: Joe Damato <joe@dama.to>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 9f8ceca047f7..246beb0bae1c 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -3427,7 +3427,7 @@ static int bnxt_poll_p5(struct napi_struct *napi, int budget)
 				cpr->cp_raw_cons = raw_cons;
 				BNXT_DB_NQ_P5(&cpr->cp_db, raw_cons);
 			}
-			if (napi_complete_done(napi, work_done))
+			if (!budget || napi_complete_done(napi, work_done))
 				BNXT_DB_NQ_ARM_P5(&cpr->cp_db,
 						  cpr->cp_raw_cons);
 			goto poll_done;

base-commit: 654084d994427e8c77dad06a906f851b4c1759c3
-- 
2.53.1-Meta

