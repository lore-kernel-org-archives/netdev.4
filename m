Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876472;
	b=VBAGfzbT9sIVWyyTWP5fmz3UfECq4wpAVhBqGHNpiWsJo36kyi31xHND1FJLntJm984q
	 d1rqSoI6tgOzY75uB1V7ji03t/QoT64PdJ7+XiM+cll0eQaFG/93GIckOTeMGv4Eb7KD+
	 EDQr96piOu2c4bmFJyVEggpQyiuNl/zmhxcXf87/lJ6WXzvKAzg0C8XQnMNBp72HRMjr8
	 a7sav10z4ZseuUu7UdSCnHVipjVFaifM6emBUpCGrQIqq3MJWJvOEAQcAsNAw9kZDUaag
	 YAbD2kWPUt7EliHkfUrJX6crfC3jn0JL/JqOkQ/CmAzA0aZBsDtlyBau8TV+5l1m5cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=v1iJm0BUWrSZcOADZoggIpNx349IRjP8TIfmFUMFpNo=;
	b=aDmdJxN7yRBC0wC6Ok3zgAwerOQDSe4xRWjIdLcURVLZoqe6Yzm7xaeLhpg4nVKlnwG9
	 VC6LVFjzW5baGEk29nzQsU3LtWBgr/d5LBB/PaxUM9cvCUJw5dysPpZuZm1UqrtG/EdQY
	 TyZ18h3BPNupAtwqows7R6cyw4DgIFDQISF21HmsKXQlnrXzd+2vDEe0I7jb7rUlR129l
	 AK0kT4Fg8uQXQF+YMU/DA7AV6WXHiGqifDH2o08rrOyGe0PlfQ+E5FwEQAahUpYt1PqCr
	 WfY/aPkCZCofVcFzEZLHTUr/lmvTb7FbRJsyJqW0OkZHKcYp4MC9EN0MZGYZ0631vww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LD7G9ZQr;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD0D606A659
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDD0D606A659
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LD7G9ZQr
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-55bf11583d9so371190b6e.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 10:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797876471; x=1798481271; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v1iJm0BUWrSZcOADZoggIpNx349IRjP8TIfmFUMFpNo=;
        b=LD7G9ZQrdrS2Ztf8E/vxfkVbg4s5VPg3127ud50RPnv4lHJU1EMG8gZBtMvCI2lxZr
         UjkVTC4dkj/KCjYtgy7oMTFE444lF++2X/8hDIap9CkoxYs6KeaDSkB+TwcQuGaQVJWm
         l0rid8SzwviOz4rlX6ltGNKB+pFvRhy99ys1D1W52luPlb6HNuniTewdhAE1sTAMxDYc
         dZZ6DC+FSnSp5bq6iyslvka7Tlhx5qiaFYC3p7sSIyCJ0TvBAwtYqFZHR6AlkZBaJJ2E
         v556g8lp3JyQ1O/W9vbKQAOsyL0QIqqw6Ur/eOPjxz5Oa2/1M8m3xA1rQWjEyvpvXtC5
         lwYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876471; x=1798481271;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v1iJm0BUWrSZcOADZoggIpNx349IRjP8TIfmFUMFpNo=;
        b=FPIUkfmmlbLNIek2V1AxdMCDjTGL44Qphd5oiwanPkWIJZ8GSxM4/ldnWiwbzCj90j
         Vy6UyVWoaRyaWW1G1sDFi8jnk3DzL6Ag5ds9te7OWYOr4QX+CYCLMmD+h9TCsYg3GWQb
         rr3GSDI6BVXTFM3Rx7A433zN8xhMylpW7CPWWrcSVL9rh/zZQx13NXQ3iccuqw2+ld0/
         DsSnHcjmnJ4hUXdJMDh4yAqrLE+vbFdTJmhnvDwnWWvxAuZgKKtWSj1/DlqYqHbGfmZl
         5acZS3tv5eTW1Es76xAMlJ9dugrHOiyuWBsGMkJe9j4VifSQFkeCbs7voEXQWdGxBI2F
         b87A==
X-Forwarded-Encrypted: i=1; AL+hErGNWoxWzf3IKAAC9GztsFX/a1eUQc7v2Ps72M9DG4J/zmUc/ORUzCj3vAh/qhXf4Hyn7aXYHk4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhBtPg0YJ6M6Cq8IYD1dSO6qFciOw+ACmWEYN7DhrvV8uWXV+k
	12Ux2j4PrlXKkeVg/NL+0TWXjUMhX1QIzphCeizJKHpSidYhxh4BnoH1qTwMP0HmHbaAjSlW2Y9
	+NfsClZkOJQSVldjqMwR57fnvFcC1bw==
X-Received: from jabf6-n2.prod.google.com ([2002:a05:6638:e106:20b0:624:abfa:df67])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:15a2:b0:587:c499:1fea with SMTP id 5614622812f47-5892d69df8amr529127b6e.37.1797876470580;
 Mon, 21 Dec 2026 10:07:50 -0800 (PST)
Date: Mon, 21 Dec 2026 18:07:49 +0000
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
Message-ID: <20261221180749.3849350-1-zhenwenliang@google.com>
Subject: [PATCH net] sctp: set peer.auth_capable only with a valid key in sctp_assoc_update()
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-sctp@vger.kernel.org, netdev@vger.kernel.org
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, Xin Long <lucien.xin@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Warren Briggs <wbriggs@cellusys.com>
Content-Type: text/plain; charset="UTF-8"

sctp_assoc_update() copies peer.auth_capable from the restarting peer
before anything that can fail, but sets up the association key last.
If sctp_auth_asoc_init_active_key() then fails, the association claims
AUTH without an shkey, and the ABORT that sctp_sf_do_assoc_update()
sends for the failure calls sctp_auth_shkey_hold(NULL) in softirq.

Set auth_capable only together with the key and clear it on failure.

Reproduced on next-20261210: a peer restart with AUTH (ABORT in its
chunk list) and failslab on the key allocation give a NULL dereference
and panic on the first attempt. With this patch and KASAN, three
injected failures, the teardown and a new association are clean.

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Fixes: 5ee8aa689780 ("sctp: handle errors when updating asoc")
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
This touches the same lines as Warren Briggs' pending 'sctp: carry peer
capabilities across an INIT collision' (net v5); happy to rebase on it.

 net/sctp/associola.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/net/sctp/associola.c b/net/sctp/associola.c
--- a/net/sctp/associola.c
+++ b/net/sctp/associola.c
@@ -1101,12 +1101,12 @@ int sctp_assoc_update(struct sctp_association *asoc,
 {
 	struct sctp_transport *trans;
 	struct list_head *pos, *temp;
+	int err;
 
 	/* Copy in new parameters of peer. */
 	asoc->c = new->c;
 	asoc->peer.rwnd = new->peer.rwnd;
 	asoc->peer.sack_needed = new->peer.sack_needed;
-	asoc->peer.auth_capable = new->peer.auth_capable;
 	asoc->peer.i = new->peer.i;
 
 	if (!sctp_tsnmap_init(&asoc->peer.tsn_map, SCTP_TSN_MAP_INITIAL,
@@ -1186,7 +1186,16 @@ int sctp_assoc_update(struct sctp_association *asoc,
 	asoc->peer.peer_hmacs = new->peer.peer_hmacs;
 	new->peer.peer_hmacs = NULL;
 
-	return sctp_auth_asoc_init_active_key(asoc, GFP_ATOMIC);
+	/* peer.auth_capable makes chunks listed in peer_chunks use
+	 * asoc->shkey. Set it only together with a valid key, so the
+	 * ABORT sent by the caller on failure does not need one.
+	 */
+	asoc->peer.auth_capable = new->peer.auth_capable;
+	err = sctp_auth_asoc_init_active_key(asoc, GFP_ATOMIC);
+	if (err)
+		asoc->peer.auth_capable = 0;
+
+	return err;
 }
 
 /* Update the retran path for sending a retransmitted packet.
