Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097361;
	b=Q7DYDGiAznv5blDZf7SnTJv6TZBpfCgmTngEt32Z06UtwnlceqezTV4opKdXM15eVjUd
	 P+GzXImw+7l6OwcyGSfFIdSeQxJ1dhauCTGQyCMtRez00dpnMEwaoazGq5wZXo8oPzjvj
	 0yJQctsXdUa9qswtx53UjSZBUSMBBvjUZNK16cwsQGUkf1iRvWFmQ+Iwur5g30Z3ztRnd
	 1dOzx/2va06TXB/pE+e2lesPt8jFsqbcHPrU7hny3WwnUS49rlkgsXxbVGFxBnpJPVLaB
	 28i61xXJUrwVT876BDC6DnkaMp4IFeQZ/rqzulQsLU6cbPqsy+4e0VL6FgaffS/g9Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bN0qlouLcrIjU4kWUBzm/kOFIDTC10XMUx+kcJjMCQs=;
	b=LJaku6kjhQdun2MKPKP9vWnKKBLjQBhytVHRhgOcWTDtcyTo1oKX9Km1SZ9zSmJHGHJ0
	 rb0QrNlLdlar2SnYQqI+JCiF2KRDkj2YOe5ErClGATIfJxWq7SM7UvB0QYT/+AMjquHac
	 owWZzlgNKBeg99Lbk/CRHGls7ukvHTMtUl3ktq8Ls89na/fG4rxuJn6n0M6aLAb6iELts
	 qv9d9BMzhpJMwji0sJyRIi6pTQbK6xZKEfQ5YD3XJtUFjWtl5cfMBMv0KWA4yQ3KTD7jC
	 VomPA/4OAeernBDno5OcgvxFktEM048n102BNMUk+M0raLsg8i2/cgFraNL8TBM/4pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AbAlfr1r;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA93F606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 17:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA93F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AbAlfr1r
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f47b6d9f93so14018465ad.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 09:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797097360; x=1797702160; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bN0qlouLcrIjU4kWUBzm/kOFIDTC10XMUx+kcJjMCQs=;
        b=AbAlfr1rKM8ed93bB8xlLblXdRbLaI8sQX8pmdrG8Ct2YJe3TscwB7joBnwy9vQcoM
         5pnJLM8B8n/l/UhUStM0wEdDkGKX/3qVyb2GDSrCOAk8sm/Xg0y9Ldv74QCmLBfcEomh
         m/uBjnMoshalTuoHo39Bm4fAQbaLB5/yVgP4b1pyR+ehJNQqeRKDPpqrxzPtf927r84t
         ZR2ifKHFCjdIuMBxhx1q61tH1flPKVJPWKI/ZQQOAuCWPAfTp/MSukzgxqMS0RLPDG5c
         EaWSZYdcoMT+Cal0BcuK4jZtuyPIUKwojy87bCPwCP/AI3njgKG4aA2CwJzFhEoDO4Wa
         FwvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097360; x=1797702160;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bN0qlouLcrIjU4kWUBzm/kOFIDTC10XMUx+kcJjMCQs=;
        b=xWKLZTN8hKoRr3zEtfkRio5vA6fN8ggW+a9XsBnvVeIGkXorZfLemQi1KpHR5eIKOR
         r81zJXzohcNMPzNSkDMcDEenegefSvxCnf6Ukk8gZzJpHyLeXWXajH8VxacSXA7PL8fK
         vfkxBXApV6httT0H5jpZSnisSwZjhjk098O6xj3C1asp47Mlv676+gVZ/8w5w8HbgJAv
         ITDOLJn/a3II76twhUJe/6GM/065dFSBfw6ofxEs9N7cBEvz1tHqB6fKc7APSJOO7+Ba
         bpsZQ++XixrBfneSnAuXn0dqGvw9boJmGIgaofCRiUe+evDttqTAmUpNsFCU+wL7E144
         wdSQ==
X-Forwarded-Encrypted: i=1; AL+hErFSbdQVm8tUa2aIxHcfRcuPUAlXKB5+/sYfyvVlm9uZ+ve4F87uzBvS5mkI6dpe3jyD34ftzrA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzlWA7uirhW8pBXuVOnGSw67WPF30+22vBKxhim/yu2PlaVe7N
	JhhVh3XnAblG3alFJyvgBCIxf/Pz1aZoyQTVoEoKNp0M6oTSmswab7mT
X-Gm-Gg: AZFdTZeEtvcr8arnLPfWTVH/FtW3JWhlbxrA6G0Pu7dPzhxBdZyHg8AN1PEgokI/sXV
	ePDbRHXEt1KTBd+siHyhAWpjnU/DZ/0MZ+h+s3BrvJdRJ79mFmTD0qoaa99T07Cp8ZCGOn/MQ0P
	+NbQVH8JreHc/yjZkl+sGwbD/QBt8leS6JAz1HPMsjgTyvrgzvuC2X5oDW+5K2Zfy30HsSGIQXc
	m2NAzZ31FA/mSolXSp8lzGG5BUorXg9UzmijrYzD/pyLaYt35y0qjj1xruhhzXlQm2/ikAQqk+K
	aS3nVa9SBx0F+nKaljJ+/+lqHgtlVQgzFui9/8r6WddsT//81lSF+bflPEOuA9vNsJgI2m5xiaV
	BVce/gW9dbfA6jqX9rxE0qwhkZCa49+4ztyDuZj/3dtUrqJnE9cXOdQa3DHnqowNZoNm09KmeoS
	l33vc2TygZmXIzJ9fzS/hstjyw64tD7h5Dw58wT1xUOfBbeBikXO/ZeO3Ftx/C00a6DyOJW5JK0
	6KYQh+q9PDCwKu17zdidCNYfS7rAFc5rxbD4tppzn+MVwykOV4W5ReTkzxRJWmJO0VQN+vtOqMV
	92xGMMaEoYy5q1Khlpm9fGDkqcSJYjwaV6QYJpCG9RjOwciXfhBeaKNzD/8yllHD+LBVCLDlZ2L
	iUItM6IJOzYTYxkLXCz/PxvIg5mltQp+veL5TZBh9sJdeWZDZdecGP+B5UXrbmw==
X-Received: by 2002:a17:903:94c:b0:2ef:df75:337b with SMTP id d9443c01a7336-2f4a9770f4cmr10854425ad.48.1797097360235;
        Sat, 12 Dec 2026 09:42:40 -0800 (PST)
Received: from localhost.localdomain ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b7044fsm6224725ad.43.2026.12.12.09.42.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:42:39 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: dhowells@redhat.com,
	marc.dionne@auristor.com
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	netdev@vger.kernel.org,
	linux-afs@lists.infradead.org
Subject: [PATCH net RESEND 4/4] rxrpc: Fix release of the ID of a client conn displaced from its bundle
Date: Sun, 13 Dec 2026 00:41:30 +0700
Message-ID: <20261212174130.138-5-ihopenre@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
In-Reply-To: <20261212174130.138-1-ihopenre@gmail.com>
References: <20261212174130.138-1-ihopenre@gmail.com>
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

rxrpc_unbundle_conn() releases a client connection's ID when the idle
connection is discarded, but only if the connection still occupies its
slot in the bundle.  If the connection could not be reused (for example
because it was aborted) and rxrpc_add_conn_to_bundle() gave its slot to a
new connection, the ID is only released when the last ref on the old
connection is put.

That ref may be held by a completed call that has not been cleaned up
yet, so when the last socket using the local endpoint is closed,
rxrpc_destroy_local() can find the ID still allocated:

  rxrpc: AF_RXRPC: Leaked client conn ffff8880038c4000 {1}
  kernel BUG at net/rxrpc/conn_client.c:64!
  RIP: rxrpc_purge_client_connections
  Call Trace:
   rxrpc_destroy_local
   rxrpc_io_thread

Fix this by releasing the ID in rxrpc_unbundle_conn() for a displaced
connection too.

The bug was found and this fix was written and tested with the help of an
AI coding assistant (Claude).

Fixes: f06cb2918936 ("rxrpc: Make the set of connection IDs per local endpoint")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 net/rxrpc/conn_client.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/rxrpc/conn_client.c b/net/rxrpc/conn_client.c
index 48519f0de185..afdc148058ec 100644
--- a/net/rxrpc/conn_client.c
+++ b/net/rxrpc/conn_client.c
@@ -692,6 +692,13 @@ static void rxrpc_unbundle_conn(struct rxrpc_connection *conn)
 		rxrpc_put_client_connection_id(bundle->local, conn);
 		rxrpc_deactivate_bundle(bundle);
 		rxrpc_put_connection(conn, rxrpc_conn_put_unbundle);
+	} else {
+		/* The conn was displaced from the bundle by
+		 * rxrpc_add_conn_to_bundle(), but still has its ID.  Release
+		 * that now rather than when the last ref is put as a dead call
+		 * may hold a ref beyond the destruction of the local endpoint.
+		 */
+		rxrpc_put_client_connection_id(bundle->local, conn);
 	}
 }
 
-- 
2.53.0

