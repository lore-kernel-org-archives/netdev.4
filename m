Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419122;
	b=EBn/sbX4iyJRaR3ahu+V2iodjzpV7SRpq4Ll8RCqPs4lmN/qyuOz7p27dzf6ENiwByz4
	 dGLAU9tPo5V7+4liYGWqZz9QgzAfpQaGjVMhr1N9JNcqsF7VMJ6LUNZgeGmT5nAtrfDb5
	 ftOtiyBkMB1d+TjmxKmRV5nx/6k3sv9G3we00GEWHgd1rRPgYjAfJ+A4IWwJMztrx9ic/
	 Vey1mYaeQ6voXOr2r4j4RQv3zdM9HoA+h8mGvC30RQ/Vp+QPVe0T5QIWcBw2pPCqV1KXO
	 lhDANoZX9N0VrFEMEbUcC++j74w7Ivj26axRwXDIt724vG4HOmCn3mo4Cufle7auc2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=Wh//Vls+IN6W8jpN/kkKt9F3h8PBG+VdjnVePEgYn4M=;
	b=kC8oCT8xJjjs4swN3jLtNavDxX+QwvNqe1vlcK1Ngc0pO1aePUeeYBis7WuI+n48H7DF
	 f5XBGaV0OeUqUahzE8EGTLB/DnQiqwhbLM+U5euUB9mnyfXgs7aEf/TZKBpHC3/Wq0xhf
	 diwE8TZoevPR5SOjCQWkqX/oVdKbf7eSr4UqTE8QoP3d2KFCBMA1dhlr/P/L7umvO8eu7
	 lWyFevlmi0IWXw7J3FLjxvKZp8SUbAfwb3FD/UI/sCs8Uc6J6p99aXdUR2bLHd2nwOBQy
	 ueSERQNJJiiZshCKtHBMBUrX2EuWeJWj0c8xBq9TCRH+zHiaUTn0CoV2ExmAYYesm/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="QW/BP3eU";
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700BF606A32D
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 21:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 700BF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QW/BP3eU
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso1883322eec.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 13:18:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796419122; x=1797023922; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wh//Vls+IN6W8jpN/kkKt9F3h8PBG+VdjnVePEgYn4M=;
        b=QW/BP3eUM9if2lkrv46ngcZtOPvkBceoRYSP/fgoZ2mavWIa9FkTn+gaIgBrWU3aOM
         bhpW8mIhdov9/Yoo8ZO73UTr9tDO2WXifPVcbPFaGx8hugSizIy/g8+55oeHz5mowLsZ
         ZjBcqOwoCJdytXsnD0qM9+F09p5SAoLuB+kpdlb2Vy8njENW7ciRCCBNLJ9hWB1mEG6D
         UieHBZ+M1Mtz0+pOfGUj5tnr5x9uy8x+LbSBTu0zogHCEDVss4qdllabnnH5/9sdTKFP
         YbDKS+O1cYUW2lCJ8eO16b4YZnb3eIqQv8VbU73SiLjRIYyRL3y31zdj1hNnLiphdqs+
         8Gqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796419122; x=1797023922;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wh//Vls+IN6W8jpN/kkKt9F3h8PBG+VdjnVePEgYn4M=;
        b=z/DMkaASQL9JPizfGFsQCM4IwxAVuCsSiauNi3jmdEi1yxKkXks97r55+RsP9q5at/
         WK9mvl62EZk2DeN7jDzGt1sMPurk92VPbd5B4RiNOqHocwXdYHEscEF7gd9uwpgRLnmZ
         WyXcH6oEb+JL6PXPHRucnGulGr8rYZ11QQBAPMTKak6TXPkMu3O7UyY6PpAVPh/k9erN
         1lMOI5p5AbV0JUQGiSywJqnSAVM5Qrrp5M/kvbKhGtgcuhkVFNIkG/r9TgBzX0QzaHZs
         lNvGappF/D3ywArPjSZqsmfvdJ3WGkuVWOBNbyEwZnzvtTQyVqR2wlfFFemr/I2JoAwb
         g/Ww==
X-Gm-Message-State: AB4q+uHP3AewKVpCeTxvOb5foMOVOVVUBde32mOclCdqBNe1TZZbfJgX
	TPnYDofiJc+dLoiitJZOYCWbray2yySDneQPxVgLTBjkGgFR0lbZdO46mV9NrcvCJklg0xZL6Q6
	qzHWdWQGM6g==
X-Received: from dybgo28.prod.google.com ([2002:a05:7301:259c:b0:386:d2ec:161a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:42cd:b0:369:fa21:ba0b
 with SMTP id 5a478bee46e88-387521f20e1mr2841407eec.33.1796419121172; Fri, 04
 Dec 2026 13:18:41 -0800 (PST)
Date: Fri,  4 Dec 2026 13:18:37 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204211837.4039719-1-irogers@google.com>
Subject: [PATCH net-next v2] net: pse-pd: pd692x0: Return FW_UPLOAD_ERR_RW_ERROR
 on I2C send failure
From: Ian Rogers <irogers@google.com>
To: Oleksij Rempel <o.rempel@pengutronix.de>, Kory Maincent <kory.maincent@bootlin.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

pd692x0_fw_reset() and pd692x0_fw_write() both return enum fw_upload_err,
but return the raw negative errno from i2c_master_send() on two error
paths (sending "RST" and sending 'P'), unlike the other I2C error paths
in the same functions which return FW_UPLOAD_ERR_RW_ERROR.

Return FW_UPLOAD_ERR_RW_ERROR on both paths so the firmware upload core
receives a valid enum fw_upload_err and reports "read-write-error"
instead of logging an invalid error code and reporting "unknown-error".

Found with Clang's -Wimplicit-int-enum-cast on an x86_64 allyesconfig
build and confirmed by reading both functions; Gemini helped audit the
warning and draft the patch. The issue was not triggered at runtime and
the patch is compile-tested only (LLVM=1 W=1 -Werror) because PD692x0
hardware is not available.

Signed-off-by: Ian Rogers <irogers@google.com>
---

Notes:
    v2:
      - Target net-next and drop the Fixes tag (Kory Maincent).
      - Restrict the patch to the two return statements in pd692x0_fw_reset()
        and pd692x0_fw_write(), dropping the unrelated enum conversions and
        pd692x0_fw_recv_resp() change (Kory Maincent).
      - Simplify the commit message.
    
    v1: https://lore.kernel.org/r/20261119171014.1534691-1-irogers@google.com

 drivers/net/pse-pd/pd692x0.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/pse-pd/pd692x0.c b/drivers/net/pse-pd/pd692x0.c
index 667e0b818811..665c1aaea981 100644
--- a/drivers/net/pse-pd/pd692x0.c
+++ b/drivers/net/pse-pd/pd692x0.c
@@ -1524,7 +1524,7 @@ static enum fw_upload_err pd692x0_fw_reset(const struct i2c_client *client)
 		dev_err(&client->dev,
 			"Failed to reset the controller (%pe)\n",
 			ERR_PTR(ret));
-		return ret;
+		return FW_UPLOAD_ERR_RW_ERROR;
 	}
 
 	timeout = msecs_to_jiffies(10000) + jiffies;
@@ -1660,7 +1660,7 @@ static enum fw_upload_err pd692x0_fw_write(struct fw_upload *fwl,
 		dev_err(&client->dev,
 			"Failed to boot programming mode (%pe)\n",
 			ERR_PTR(ret));
-		return ret;
+		return FW_UPLOAD_ERR_RW_ERROR;
 	}
 
 	ret = pd692x0_fw_recv_resp(client, 100, "TOP\r\n", sizeof("TOP\r\n") - 1);
-- 
2.56.1.915.g69d5ec7298-goog

