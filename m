Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374573;
	b=nSNd/vk+JBoMsfEWom+ceOxtiaIppU6CQdu++Y5GBJKebfuB6MJPcQ4syCbHVPrvBNuP
	 bZg18WNVrvCAdVzTFW6jU76l55yAZNf6dV3waVl+fd5uXoh6m6eCfiVKaGvgRF3IOOBB/
	 66DEooCqh4Ct39DSiB9rhVP5/SR19jg2WvXunkH25FtlZxyGc1IaSAOoAFy5cAHx2lx0u
	 oUPm0dixwEQlZfLUdKFhi2SzO8+EQiDamFo4hsEaGdYgU53slF2DKY48hDoIq04UnAApR
	 vBw80bQbw5qghZ1Q08uh7i0W0UD8lFVjKHDX1EjWPBQQOECBcpyZNiJ0SkDukccY8OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=IZ++kDKjif2XplmiQMgfbAPXvVvZRu+2wsXVMqxcoms=;
	b=Li+dSNED6MCUt4x6M5I97tQQ5wKDMGhjt1YJ0mZYxlvXkfUxmma6viKq8Yi0R2xKN1eT
	 suh1OQttzHbgrvaIBXLfTJlW5B2QfwduDdwH89R0e6gi7wrsztF2n1KojSUgNf0SmhvDC
	 jyVK5Ig+Nj/Ls9Cvv4seNaOr/vj1gimpULSQX+FwaPpUiKGcAxTE/NfgLlCy0GOcmI9/v
	 BA/MbgMgUoFG2jnoiGuRvAsvG9tPFMuqK2bRI5jEtpZOcIE/EB+I6/RcpLATE/fpDMQ87
	 3/LNZDem9cpgUo4EM11tGDqyoEIXt44F8n91ZtZqjRNpZOqvcTDMrTA6iGqHPNzKoBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AEaDcsCK;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1BA4606A332
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 08:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1BA4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AEaDcsCK
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0a5868265so7482765ad.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 00:56:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796374572; x=1796979372; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IZ++kDKjif2XplmiQMgfbAPXvVvZRu+2wsXVMqxcoms=;
        b=AEaDcsCKwuhWlGDKnCKYqQJNyt0/ZC9r6QDCfotm5zHRP4eeQcM3NiJu9hjafFa/Tt
         amxj98THivDAYtU+VXUVKc2zAV5J1boBD/3F15bvUY9H3xycsv4qSzErDaUj81G3rZ/5
         p4GXzb8qPH2Ge2ncg7+xea7msPWRxBXtzWFrUfgfRTAMZB2ru8nXLrrir4qf6+EzwOSH
         E2XaVDO17QAFt6VZHVvJXjWZC8cEAkvRf4JrxEDzLrkho2HY2NGhol7m19e6/gHYEOT2
         aOTmgd8gQQuybWXVBxtAmmtSfzos8kbcnujFFFsvpoQfxfVyFi4DUT8Km6XWQLM2uieF
         ebXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374572; x=1796979372;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IZ++kDKjif2XplmiQMgfbAPXvVvZRu+2wsXVMqxcoms=;
        b=dyKLV6+rtBPrlzwInHxZz1WMCtvHlBWHXVcS+vBhR+rFt04cbWgeRfWcPhoExuKDZu
         TlrCj5V+Xn8vXEhzk7rTVjh/nS28xF94ipx97/Sv0TfH9EpmhVaRYKDikAQWw85uyvwW
         aKPc6hE/gZLSMRVYoNMZ7Aj5KnYKpmQlvo4JFa83M5pXdmkK3ZpDf9WFzoXJE57MJEIU
         j03RPFajk3J4JnfTRH5Xe4JZ3Uc0vXS6jKeoLqKUO9Zz+KR2DvHI/JIZprWvRT0okXYe
         tM8guJYmpimcPdYDocxORgDp07Dhad1ehdhdO3gVdIGy3wYt4L++jiHVngev2r4e29Yf
         lZwA==
X-Forwarded-Encrypted: i=1; AL+hErEQymmVaKEmSX4nSUU1AePRcU22tt7ZnvxhuV1RFSH1FfRSs12iOpSwNJP2sTTU9DXkV8s3CKA=@vger.kernel.org
X-Gm-Message-State: APuU4Z98hr5t4gDyb+3shrn71El3Y5djhh7VT/pXO35QS1BPGU+y6vh5
	5P9cmBiVeD6RajSQOCc+ziTRF9Vr0lKAcQPtXcj8UzJ9h8RyroeZblPE/Rk/5W3sQPQJ3s2CXFY
	1g7aekw==
X-Received: from plhj7.prod.google.com ([2002:a17:903:247:b0:2f0:f191:89ae])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:2a8b:b0:2f0:3c38:914f
 with SMTP id d9443c01a7336-2f1ba1582e5mr12632865ad.45.1796374571769; Fri, 04
 Dec 2026 00:56:11 -0800 (PST)
Date: Fri,  4 Dec 2026 17:54:36 +0900
In-Reply-To: <20261204085551.1518105-1-kuniyu@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204085551.1518105-1-kuniyu@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204085551.1518105-7-kuniyu@google.com>
Subject: [PATCH v1 net-next 06/10] tcp: Factorise tcp_plb_rehash().
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Yuchung Cheng <ycheng@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

We will introduces Generic PLB.

It will share some code with tcp_plb_check_rehash_ecn() to
perform rehash, update plb_pause_until, and increment stats.

Let's factorise the common part as tcp_plb_rehash().

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
 net/ipv4/tcp_plb.c | 46 +++++++++++++++++++++++++++-------------------
 1 file changed, 27 insertions(+), 19 deletions(-)

diff --git a/net/ipv4/tcp_plb.c b/net/ipv4/tcp_plb.c
index 0006d3b1bf55..794bddc4dc2d 100644
--- a/net/ipv4/tcp_plb.c
+++ b/net/ipv4/tcp_plb.c
@@ -41,30 +41,12 @@ void tcp_plb_update_state(struct sock *sk, const int cong_ratio)
 }
 EXPORT_SYMBOL_GPL(tcp_plb_update_state);
 
-/* Check whether recent congestion has been persistent enough to warrant
- * a load balancing decision that switches the connection to another path.
- */
-void tcp_plb_check_rehash_ecn(struct sock *sk)
+static void tcp_plb_rehash(struct sock *sk)
 {
-	bool forced_rehash = false, idle_rehash = false;
 	struct tcp_sock *tp = tcp_sk(sk);
 	struct net *net = sock_net(sk);
 	u32 max_suspend;
 
-	if (!READ_ONCE(net->ipv4.sysctl_tcp_plb_enabled))
-		return;
-
-	forced_rehash = tp->plb_consec_cong_rounds >=
-			READ_ONCE(net->ipv4.sysctl_tcp_plb_rehash_rounds);
-	/* If sender goes idle then we check whether to rehash. */
-	idle_rehash = READ_ONCE(net->ipv4.sysctl_tcp_plb_idle_rehash_rounds) &&
-		      !tcp_sk(sk)->packets_out &&
-		      tp->plb_consec_cong_rounds >=
-		      READ_ONCE(net->ipv4.sysctl_tcp_plb_idle_rehash_rounds);
-
-	if (!forced_rehash && !idle_rehash)
-		return;
-
 	/* Note that tcp_jiffies32 can wrap; we detect wraps by checking for
 	 * cases where the max suspension end is before the actual suspension
 	 * end. We clear pause_until to 0 to indicate there is no recent
@@ -86,6 +68,32 @@ void tcp_plb_check_rehash_ecn(struct sock *sk)
 	WRITE_ONCE(tp->plb_rehash, tp->plb_rehash + 1);
 	NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPPLBREHASH);
 }
+
+/* Check whether recent congestion has been persistent enough to warrant
+ * a load balancing decision that switches the connection to another path.
+ */
+void tcp_plb_check_rehash_ecn(struct sock *sk)
+{
+	bool forced_rehash = false, idle_rehash = false;
+	struct tcp_sock *tp = tcp_sk(sk);
+	struct net *net = sock_net(sk);
+
+	if (!READ_ONCE(net->ipv4.sysctl_tcp_plb_enabled))
+		return;
+
+	forced_rehash = tp->plb_consec_cong_rounds >=
+			READ_ONCE(net->ipv4.sysctl_tcp_plb_rehash_rounds);
+	/* If sender goes idle then we check whether to rehash. */
+	idle_rehash = READ_ONCE(net->ipv4.sysctl_tcp_plb_idle_rehash_rounds) &&
+		      !tcp_sk(sk)->packets_out &&
+		      tp->plb_consec_cong_rounds >=
+		      READ_ONCE(net->ipv4.sysctl_tcp_plb_idle_rehash_rounds);
+
+	if (!forced_rehash && !idle_rehash)
+		return;
+
+	tcp_plb_rehash(sk);
+}
 EXPORT_SYMBOL_GPL(tcp_plb_check_rehash_ecn);
 
 /* Upon RTO, disallow load balancing for a while, to avoid having load
-- 
2.56.1.915.g69d5ec7298-goog

