Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574161;
	b=yHMqlmI2+M5p/XFAPAvrZRmFnW9JCkIUVyWzoLgr16xxqnJCsXjx92Lzsbg/XZxqbnLQ
	 j03PecAjHteooJ//ifHBb5D6rmi2jZG8gXZ5EPVPcDoKU9SHb9Q7XYEKq/rt2NNB9JoJC
	 3djfyCtudG/xlPe/gtmSuOr4h3QhBdAnF1xwdSO+HF6Rcibj2dsGMoC6Tk4hrUK4TS4Ag
	 hKkNj+9KBHUMButaCyVnYKwgj1cUVeBWIWnxEnwUkWSdtwY0buUFeKTREuuVz9PlSorjp
	 RhFGD1Bdl5GvIJx4GGlvEetwpz5y8PGdyHEN7K5+lW1d/36M3l7pNcmDtBptu7I0zWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CkdoPS9g0zew456NnMZHHSAmnLPVKX+53xh0s6tKuWA=;
	b=TRIAAJvcHc4UBRy2bA1DceXE2mSbywQNK7tCVcyv8vt48pcR4E6oUJlRndCt4Yf2KfC1
	 aXAOqpAX9NGGUfX2JU0kn0fhRYy7flv7oet2GWtgnDsooxyboPAjDaa7pBopFfgTuVO2x
	 G6fwnnmCw5BWO3ozkXi4B5CM6B0f9Xg6JEGub2iSTLT2FbZMbDbb9dn6yDWfF82rU9BPB
	 puHvzkUa+l/HEIG0MDf+3xG1/SCGRd8+IRkG5ieWjDaQwnTHwgy1jzxMW4T4UAw/B+gzF
	 k9CHw09AoI9eErzMnERQfAP48KrOnKC9Qx0TEOe2WQTcE6tISp/skakcIJecJG1/r+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=klMifZcf;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D05606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 06:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1D05606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=klMifZcf
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a2a394335so2031520eec.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 22:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797574160; x=1798178960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CkdoPS9g0zew456NnMZHHSAmnLPVKX+53xh0s6tKuWA=;
        b=klMifZcfyxyYcGD7E/fyrM/DlbtsSTAkqhaShJzvOR1lY/g0+EX1TPMfssoxi+G3yA
         hENbZbUFR3dSHX6kG+uzx03r1akTewvciz7ftITuVztWHJ0sH9vsAhGQRVRNy+V74C1/
         OZE47Bh474NRCI+dTnS7Ti1yyAiar8hUJEnWs9IfUvw+82F+HggR+fZKERWX+YR9GXAv
         rcY4HP07Di9pMODFrUx2+vvD/hkSydR3qqC3RW14fiOWjOV8c+R3p8Z6ilhTKLNxE44d
         Str6LXC86MBrSAO3GfqroYRKwE4NfuuUSb2El6Z3LLdBs31qHz60uXMP+Gk1am3rhHTG
         N6/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574160; x=1798178960;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CkdoPS9g0zew456NnMZHHSAmnLPVKX+53xh0s6tKuWA=;
        b=vHTLICk2s/ZRvpYmWnINiAxTnCooDT7k8mCEObIINPhj6re0+1QHljP1wN96oz7i3T
         a8HIDKyJwbj4vwfnAgREY5y9NXzgz0TW/puxEtj9MtLkhx9bZJ3EdS1XwfmM7jIJfckD
         eJSYprf3zNFZ9xR+RybXdHVqoiljE20iCpL+50xnlrZxeuEOBlbWNNlEbBCfOkxsa+X/
         jDkPJ1HV5H0xaQUYsh+w7F3xL88VnXWtVN78lc85ipusF8Kqcxz4tq888Frrhvs1ei2F
         9BbzL5uDTnjKcsj9ZVNcbVJJOsXc2eG2/YkngO7pTR2GoFvmbwYiOpZ4yFD2J/5LC2KB
         jRkQ==
X-Forwarded-Encrypted: i=1; AL+hErGZLiTO3mZmnrvByyYQiPY4y1xR80tyjxYcnEzMWYVHq09LFYf5hHsGEMc+SpC16AQfbWedicg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6HkbS3LyAKVj41JzQ5lemg04N2z2mA4VX6rMpNmIVTXonCNF8
	ZNJmF2kCZZjhmWynbrngvoas2HfljQjH/5aV8KipQMyc4wjaBvjnbKGX
X-Gm-Gg: AZFdTZfKQ1lx73f89Pz2OHRNN8A6GqA91peudAlBG/CrqM/tYmXPgoi4QR+Wv7fleX1
	NwrD3xxwgrDVvjcMjrXDXhf4oPeZ6Cpuqjdzg44jyUnKtB4CPppccpndCM4C3+x4/uURjG2+z0H
	ME5r2Satnk+YrzZPBGalOv0iJ5jg45XhAJW0nOXp3Al+WUk0llxk25EcueHXuEfYujsE0G2bmKQ
	jjko079iWuF7mbhNv1JynfCJehKr2duCvtRdQs9mn/LIL2GwpyIVQA0BuE3X/BfSVA3En4NmxLc
	Yf0aERzHYsRWu7WwJH3w2OjutMzFgqlg+3DnO5YU9LuWWegvmsdc14uU+HZ6Q/XRjPuyVYgfO3F
	M9kxnpsO2orEJUHuoQaXkf7IW8yuGYQu5XHxlgiXEZiIPZYbcaZcXL9DINR5jFfnRwiSSKC8cab
	HxGW7eIhiCisEmWwzXaQuLpA+JDHKYhdijAl3FW2MJCY9rItgIyKXUgXAnmY92usattIqFErAqA
	G024gvPz0USrPUtwFBG184xG39UGndhAYvxBIKOnNgBJhO3horWRX8MyfJf9hdvVtx/YO3KUqZv
	/5hCscEse5vbeoceTlz9cednHVXSmhUCk8jmvGiBIw839KbDyxsyH95KYuK/RKEg+klxhYhP6rP
	9rZMh
X-Received: by 2002:a05:7300:a145:b0:387:4c40:b7a0 with SMTP id 5a478bee46e88-38a725b3710mr5270134eec.14.1797574159402;
        Thu, 17 Dec 2026 22:09:19 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm28980265eec.13.2026.12.17.22.09.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:09:18 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Jakub Kicinski <kuba@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Paolo Abeni <pabeni@redhat.com>
Cc: oss-drivers@corigine.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH net] nfp: flower: fix qos_stats_work deadlock
Date: Fri, 18 Dec 2026 14:09:09 +0800
Message-Id: <20261218060909.55086-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

nfp_flower_setup_meter_entry() holds fl_priv->meter_stats_lock while
nfp_flower_del_meter_entry() calls
cancel_delayed_work_sync(&priv->qos_stats_work). Since
update_stats_cache() acquires fl_priv->meter_stats_lock (via
nfp_flower_stats_meter_request_all()), this deadlocks if the work is
running during deletion.

Release meter_stats_lock before calling cancel_delayed_work_sync() (still
needed because update_stats_cache() unconditionally re-arms itself), then
re-arm qos_stats_work under meter_stats_lock if a concurrent addition
incremented qos_rate_limiters in the interim.

Fixes: 26ff98d7dd20 ("nfp: add hash table to store meter table")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 .../net/ethernet/netronome/nfp/flower/qos_conf.c   | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/netronome/nfp/flower/qos_conf.c b/drivers/net/ethernet/netronome/nfp/flower/qos_conf.c
index 111111111111..222222222222 100644
--- a/drivers/net/ethernet/netronome/nfp/flower/qos_conf.c
+++ b/drivers/net/ethernet/netronome/nfp/flower/qos_conf.c
@@ -599,7 +599,7 @@ nfp_flower_add_meter_entry(struct nfp_app *app, u32 meter_id)
 	return meter_entry;
 }
 
-static void nfp_flower_del_meter_entry(struct nfp_app *app, u32 meter_id)
+static bool nfp_flower_del_meter_entry(struct nfp_app *app, u32 meter_id)
 {
 	struct nfp_meter_entry *meter_entry = NULL;
 	struct nfp_flower_priv *priv = app->priv;
@@ -607,15 +607,14 @@ static void nfp_flower_del_meter_entry(struct nfp_app *app, u32 meter_id)
 	meter_entry = rhashtable_lookup_fast(&priv->meter_table, &meter_id,
 					     stats_meter_table_params);
 	if (!meter_entry)
-		return;
+		return false;
 
 	rhashtable_remove_fast(&priv->meter_table,
 			       &meter_entry->ht_node,
 			       stats_meter_table_params);
 	kfree(meter_entry);
 	priv->qos_rate_limiters--;
-	if (!priv->qos_rate_limiters)
-		cancel_delayed_work_sync(&priv->qos_stats_work);
+	return !priv->qos_rate_limiters;
 }
 
 int nfp_flower_setup_meter_entry(struct nfp_app *app,
@@ -625,13 +624,14 @@ int nfp_flower_setup_meter_entry(struct nfp_app *app,
 {
 	struct nfp_flower_priv *fl_priv = app->priv;
 	struct nfp_meter_entry *meter_entry = NULL;
+	bool cancel_stats = false;
 	int err = 0;
 
 	mutex_lock(&fl_priv->meter_stats_lock);
 
 	switch (op) {
 	case NFP_METER_DEL:
-		nfp_flower_del_meter_entry(app, meter_id);
+		cancel_stats = nfp_flower_del_meter_entry(app, meter_id);
 		goto exit_unlock;
 	case NFP_METER_ADD:
 		meter_entry = nfp_flower_add_meter_entry(app, meter_id);
@@ -658,6 +658,15 @@ int nfp_flower_setup_meter_entry(struct nfp_app *app,
 
 exit_unlock:
 	mutex_unlock(&fl_priv->meter_stats_lock);
+	if (cancel_stats) {
+		cancel_delayed_work_sync(&fl_priv->qos_stats_work);
+		mutex_lock(&fl_priv->meter_stats_lock);
+		if (fl_priv->qos_rate_limiters)
+			schedule_delayed_work(&fl_priv->qos_stats_work,
+					      NFP_FL_QOS_UPDATE);
+		mutex_unlock(&fl_priv->meter_stats_lock);
+	}
+
 	return err;
 }
 
-- 
2.34.1

