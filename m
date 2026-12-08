Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751206;
	b=dQoerz6Hsoamf8URf/p12ZH7LQROpEUSCZoEWEeb9AH5Ev4lURykg2EA9sYPMvOpPCvc
	 eZQy3SnW4tdayd2FZltVmgiviAJGt4T3zKLOcyNC86kYzbUdksDFHmHK3w32e7IBURgeR
	 Ab1VyiHHR8FbUR6ygmhI+cKsC+MqR/iQ1d7aOtvdzJ81CKL98KwpBmEHhl0ZCRsYAA62j
	 RzRyYa9gZ7rETRzDueho8QAFW21Y0glUmeNC1YT2NIkqFmolQGGbxs3LU0hGISgIssx2v
	 NqTrPt8PzSWl/Q9E0+ttwtPvZ7riUK4S8dXEZauCDPeaRTOxsAckrjN4qMfczBIH6zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KzSwjvxsuSbqAr6nL/10khF7EN147rdqYRQkW7kExb8=;
	b=aqFZs70aCVWNaKRwxDVImQoPg9ihx/b1O959j10hW2tpXTJgq1KV5SmZqVdaY+umDlSt
	 X+G7dDitPaCcdahhDAJpk/jkiCfoz6YiT7EAPjPGR8NYcuSeVOw1QxaYsubjKwZ4q3rBd
	 Ba3vZj18G55XC4uW6LiyEjhZXsRyBexKEa3NcH6TquMd0IPRb8n4+eQg6oYG77PUGIiDi
	 IeZ/JBVUTULtXPRslwXwZjsgNwKJqgRY0ofYM4SQBHqnXc0GMMCX9PUNSjbtTAMqptWZa
	 8ROlXyX7wpPcWWOk8afUi19oRtscaW4zwPIkWlBcQ7M1iDBuSSAiP05qXrmjOvFGSIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T06iYjau;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A32606A333
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 17:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58A32606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T06iYjau
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b6b22be970so33173b3a.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 09:33:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751206; x=1797356006; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KzSwjvxsuSbqAr6nL/10khF7EN147rdqYRQkW7kExb8=;
        b=T06iYjaum5I+OTZxajodJ6giYSn2ROamG3ifHhfJMCWXvI1zkzQF2Hqfwah1vBOJoo
         WcagtlZySJHA7HoUXWxM98GpnTmzDJXhxrCa9D/iD39zJwl0FIexe8rRx4WtHMofZ0VX
         WhfyiGAIwfngXrpWIiVeC2pjvTbEi7Rr6jU5YwMAJRY9pX7yzMeE784igP/zKfZ/WAOo
         A6x3IXMDNPY4V6OUU15r0AIo5hFCOrqFhVoAAVZS7wFtpsQDb3LkYkctZ4fiIzt3jQTt
         6rGyYhuHrRCvTWWhVfHBXM+C9uarQNIhnyUwSFJASNYs/feWrPb3EdNjDvaI1Gw3m1+U
         zRKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751206; x=1797356006;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KzSwjvxsuSbqAr6nL/10khF7EN147rdqYRQkW7kExb8=;
        b=tigEri7f616d8wgKZ6WV8FcSrnrIK8UxdyJTamuUSF89do2zwum5cY2IxOWnqDxuzr
         3zslEAIkTthtqXXVoA1JsvjA5WMj7/tvw3zPLHYdrQU2/BgboFMdeDiX/fvALXMHN60J
         /2i4Aoz6IkLWQn3bTd5ulBQYhjNvkWXPaLvC/1pfCWghwMn2HXNz+noWt12LPk2l6fLF
         8/yOim/GfZXSfrJTrlqIg5r7qXVFHz8MXzRDXub8m9BUMVXIMDYtM3t7FcoUhWWvqzx3
         ZBBs0UCuxqK8zLV0wE1gC/YbwAXv8jm01qyFsM1+SHzcyb/2YiaJORv1hn4XG60sr3ug
         smqw==
X-Gm-Message-State: APuU4Z+feVlP0DwygY8T/D6N/KxVPaXtk8quiRWJej/aOTBKMnzkPK6e
	FW9AxgwyP+ycP7NRj68Uz21bQeHVtzUUBAEmFM4/No4/4rL0PBXaGTX0jB/u5HySrFlUqA==
X-Gm-Gg: AZFdTZeu6wmtXZlpenY/FF/QloKGdx6w939MLEjgoFOGj4YghvuqxxwXgV6uq55GNTk
	HpONnoiypSgTCElNxzWy5UeIs8bMPstVJdMXoOZHF2HSBi+wxARxs7vUfQKA68z1QNeUGFikl6E
	lIsk3cQiMhSTRsOr+tU5+xZDJNziYOEvSLMpozC8APfEVo7EXtMvBvsPJVRjcfkswuivBprV+03
	qpmJGc2EqE1htXpM7zsp2cCj1WcLvjXRFeShIk87tAr3hb2Lxslw9pGBkLbI9+bDTxzU+APBOC8
	26RsSBzgAxBNHOmxs7PcxU4wIZwFSQUOYPfWJ1XLlsCWz/BSggp5M7XzFBZiGEoqbME2+DebXob
	7kv5GnqPacubFTh9QPkhuBwAxkL4MAizPt89MoAnedBsIqGchrpjQrcVneHZN5RwQZHqUxeqafj
	t3dYrjwbuIpw/jtlszbfCadKXcSnyLYDDUXLQxnj4l8tYC9tXDiQyJmPzyQWF0rxSapwpUoFvUB
	TiatJ/C2ilN3EiEc6qYzT25dhZg0FyzT0KcvuVXnlKLAG2fll0W5dFOu38S38ny1uM79Vhb2hT0
	zxFMh5gwrv0XMD/Tj4z5TDHDQGX3JPmPYWS3J4wrqW4HoVjFan3kcIkJtwm+IiTBIJEAeMUQZdk
	IB6iThGh0GUasAvygTgdQkCSfq7KewUDM5ID0GHxplDMl1k+m8kWAEItmsvqo5PFcH9VuQpY=
X-Received: by 2002:a05:6a00:3492:b0:8e2:eb7:35b3 with SMTP id d2e1a72fcca58-8e4ff5deef6mr234446b3a.28.1796751205604;
        Tue, 08 Dec 2026 09:33:25 -0800 (PST)
Received: from knomputer.. ([2401:4900:8f55:f867:a096:b84a:16e6:b883])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fbe8aebfsm121579b3a.32.2026.12.08.09.33.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:33:24 -0800 (PST)
From: Anant Garg <anantxgarg@gmail.com>
To: netdev@vger.kernel.org
Cc: john.fastabend@gmail.com,
	kuba@kernel.org,
	sd@queasysnail.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Subject: [PATCH net v2 1/2] net/tls: publish offload state inside device_offload_lock
Date: Tue,  8 Dec 2026 23:01:12 +0530
Message-ID: <20261208173113.144471-2-anantxgarg@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208173113.144471-1-anantxgarg@gmail.com>
References: <20261208173113.144471-1-anantxgarg@gmail.com>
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

Device offload setup attaches the TLS context and releases
device_offload_lock before do_tls_setsockopt_conf() records TLS_HW.
On NETDEV_DOWN, tls_device_down() can therefore find the context but
skip tls_dev_del() for a direction the driver has already added.
It also clears ctx->netdev, so socket teardown cannot recover the
missed callback and the driver's offload resources can leak.

TX setup also installs the device transmit validator after dropping
the lock. It can overwrite the fallback validator installed by
tls_device_down().

Record TLS_HW for each direction after tls_dev_add() succeeds and
before attaching the context. Install the TX validator before
releasing the lock so device shutdown sees the complete setup.
Let the caller record TLS_SW only after software setup succeeds.

This issue was found during an LLM-assisted code audit and checked
by manual code inspection.

Built net/tls/ with W=1 and CONFIG_TLS_DEVICE both enabled and
disabled. All 965 software TLS selftests passed under QEMU/KVM with
both patches applied. No TLS offload NIC was available to exercise
NETDEV_DOWN on hardware.

Fixes: 3544c98acd09 ("net/tls: narrow down the critical area of device_offload_lock")
Fixes: 4799ac81e52a ("tls: Add rx inline crypto offload")
Fixes: c55dcdd435aa ("net/tls: Fix use-after-free after the TLS device goes down and up")
Cc: stable@vger.kernel.org
Signed-off-by: Anant Garg <anantxgarg@gmail.com>
---
 net/tls/tls_device.c |  6 ++++--
 net/tls/tls_main.c   | 11 ++---------
 2 files changed, 6 insertions(+), 11 deletions(-)

diff --git a/net/tls/tls_device.c b/net/tls/tls_device.c
index fa7170cd4fd..f1457df2feb 100644
--- a/net/tls/tls_device.c
+++ b/net/tls/tls_device.c
@@ -1194,14 +1194,15 @@ int tls_set_device_offload(struct sock *sk)
 	if (rc)
 		goto release_lock;
 
+	ctx->tx_conf = TLS_HW;
 	tls_device_attach(ctx, sk, netdev);
-	up_read(&device_offload_lock);
-
 	/* following this assignment tls_is_skb_tx_device_offloaded
 	 * will return true and the context might be accessed
 	 * by the netdev's xmit function.
 	 */
 	smp_store_release(&sk->sk_validate_xmit_skb, tls_validate_xmit_skb);
+	up_read(&device_offload_lock);
+
 	dev_put(netdev);
 
 	return 0;
@@ -1281,6 +1282,7 @@ int tls_set_device_offload_rx(struct sock *sk, struct tls_context *ctx)
 	if (rc)
 		goto free_sw_resources;
 
+	ctx->rx_conf = TLS_HW;
 	tls_device_attach(ctx, sk, netdev);
 	up_read(&device_offload_lock);
 
diff --git a/net/tls/tls_main.c b/net/tls/tls_main.c
index d24e86e7f42..f0ee17acf62 100644
--- a/net/tls/tls_main.c
+++ b/net/tls/tls_main.c
@@ -629,7 +629,6 @@ static int do_tls_setsockopt_conf(struct sock *sk, sockptr_t optval,
 	union tls_crypto_context tmp = {};
 	bool update = false;
 	int rc = 0;
-	int conf;
 
 	/* TLS and sockmap are mutually exclusive. A socket already in a
 	 * sockmap (i.e. with a psock attached) cannot be upgraded to TLS.
@@ -709,7 +708,6 @@ static int do_tls_setsockopt_conf(struct sock *sk, sockptr_t optval,
 
 	if (tx) {
 		rc = tls_set_device_offload(sk);
-		conf = TLS_HW;
 		if (!rc) {
 			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXDEVICE);
 			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRTXDEVICE);
@@ -725,11 +723,10 @@ static int do_tls_setsockopt_conf(struct sock *sk, sockptr_t optval,
 				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXSW);
 				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRTXSW);
 			}
-			conf = TLS_SW;
+			ctx->tx_conf = TLS_SW;
 		}
 	} else {
 		rc = tls_set_device_offload_rx(sk, ctx);
-		conf = TLS_HW;
 		if (!rc) {
 			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXDEVICE);
 			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXDEVICE);
@@ -745,16 +742,12 @@ static int do_tls_setsockopt_conf(struct sock *sk, sockptr_t optval,
 				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXSW);
 				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXSW);
 			}
-			conf = TLS_SW;
+			ctx->rx_conf = TLS_SW;
 		}
 		if (!update)
 			tls_sw_strparser_arm(sk, ctx);
 	}
 
-	if (tx)
-		ctx->tx_conf = conf;
-	else
-		ctx->rx_conf = conf;
 	update_sk_prot(sk, ctx);
 
 	if (update)
-- 
2.43.0

