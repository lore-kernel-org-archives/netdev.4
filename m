Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017663;
	b=SLb8qk5x251JRMPg6p8uuuqWpwNuOUMyyU3KibDF+xpCKAwMu5oy4MeZICb7ip5iOVgk
	 GxdQC3vBOEqAHhteg6Ga1K6E8y0iD1TALtzolK2r9RBPeI/JK83UDKxKzbP/c+AdkpVxt
	 YSjHq87wvWUYkJPEAO6wax9VOFfMoD2HujRVBEQ/1cs1pmr4kThJ+mZUBlUuZgYDa92RV
	 MpyXgwMROpWrUZHuq3RAc5leN7ydHspyTeSa7ubkU4kRo9Vtzv+wJoq/LznqA2T2jYu+z
	 xbt6vqaKPhju9quwJuzGG8HIXexpwmrzsZqbYD+RZKud4Kdm+JbTd/EZ20rNC8xotyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID:In-Reply-To:References:User-Agent:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=M6ai0pH9R7cud0k0RDgREZMoTEfQjmC4BwSIwLZk9qI=;
	b=4hdpPxVDaSAsVMQhm0EA2zu2/VFP3nniMGpSVlZPXWPW3Qphogp+BvQ+c56nmi8wHGad
	 IIsxtvkOWETEjNKQ9j6flWfTpHAePWNswnJoUCRL9/UqYPRowMmX3llllciNTrwB7/6K6
	 f6Y4NTrPbwQd8ezZF6wrg/TYFVcRKIGl/k+XgC7LpV2h8K/eu2+9Uz46Uf9WBaNEKb26q
	 pqAJguLENce1OM5wnEIzplETLV5cegY+caIO51XXQIdh8x8FdJos7z9pOsD7ohiNpiGR6
	 svxHw0lWEF4olHjXaHO33FquB1e5q4loC6qUYayGZB4uSEV1j9tqLReROSlwIw4pKGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5MUMnBC;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6807E606A329
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 19:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6807E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5MUMnBC
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1897021easo1111405a12.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797017663; x=1797622463; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:user-agent
         :references:in-reply-to:message-id:date:cc:to:from:subject:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=M6ai0pH9R7cud0k0RDgREZMoTEfQjmC4BwSIwLZk9qI=;
        b=i5MUMnBCwUI5cmFXriTfZzwca2yAxezjBiYQCxc0oU0x1rk7roW8ThJ50lSVMNY5IQ
         jNIu8cCFGQmWVrd4IkG5CaC9C3yTVs/BxTH0DiODt/tdiP2Q6kY2uDK6csaa1eodQqwA
         8gMrXp57f1vQgXzEAFzfVS3YeD3jpbKZs5Q2unCobfsS8eNf0KVcpdCG5wkj8ikLCf2p
         nhKOQ2RkFqNFxE8Gq5wdB8AvIC8FMKyPwjjPyRj+/scrXhxDHmagS0ft+bBihVJr1R12
         d/G+AILpARUfin7mr8uUsXRnqNHQXY/44MnhlZ58la3/4eLG9+JuspPdEhEpUevJAIA7
         /9Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017663; x=1797622463;
        h=content-transfer-encoding:content-type:mime-version:user-agent
         :references:in-reply-to:message-id:date:cc:to:from:subject:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M6ai0pH9R7cud0k0RDgREZMoTEfQjmC4BwSIwLZk9qI=;
        b=xNm935blYDhcfMLr4cTWWfXrkmyd8hTM/kvQEmwr9jGG5vbuvnb/mqvoUC20+CAq2d
         CI/FWkXJm9WReORh3bonsJqsAtgKsseDsaaiz838Y1BTC/D6r0qSEkIguHKq/9Ek6H3n
         3poglQzrmYQOH3Dd0J3pwngEM/HrzGS2zgDoEMGfzxyeK4o8TCJHmHroVHVIlUtGSFOa
         wVmWzR5yxJnfZWM2/Z6VZxYO28DIiW8SbmoJ2IU2QroDTybYV36m0NV65qwkHji/SECV
         B0lwo3hKXifqImUipghXpGfah1gPVa4V2JFYDZhFaFdDppTOTj/3IH49FgRe8UX8TFla
         Zjsg==
X-Gm-Message-State: APuU4Z/ORoI94vNLaQrRbbhYd95Ivcb3rsNqnwDHfkA8Y3BxLWdcSuEq
	9QPU4e8GeN+1qKFYROOiOvpm1vwP8WoNYl3yVYmCV7BsLHPnTpZ/MbAj
X-Gm-Gg: AZFdTZcb4EUU6DGiuJMPkkIznPCXSbLA3cDodxJCndmT4vuYTG/0JwCPls3kyj9m402
	/1fvuedWhnUnUr2FHvMWuSNJveJrci6RFasHNw2cnk5nsIRfj2hEKMp7gexw23hYi2MEWxb3+4m
	oEkRevFRww1UFBG8MoWh7izVHUySZHj+dm9OElJO75zPDOr1p0SSCjN0b2p2lJQLZOxGnFZQBmf
	Hxvw5I6/kyZ6MFbOwl9QNwFfVWIrmYQ/tQrbNQZqSfh//mgHjzE2FurNylqyTGmzt3DloFhYFRh
	s6B1FoWpuV2uythvJk0TTf4R8w+vMkVqLEimn8N6vyxmCB+djMHV5qYLhCCQJ45X7JQB0Myl+TI
	LdT9qfHO3T+yOR3xdw0xqxpBcDOr/NkfDHQn0Qe0xDc+jU22IEUVxcmBjHUF1POHJj1UPFslJwz
	mkGKxASQOGo+KnJWxg/vvNOhvMzTxgQEZsMOUfwN9dfOGh/RJ1XVtJkFkZ+fXYst04QCN2AZZoT
	3B94kPebN1+Gr7sZNM4jj1cmiHaOdKz0AUBY5Fovd6aQQwXnJbA4FjkGSBxI2Wksc16dx3qYfTK
	YY5OSA6PmPfb/hjchhFeX+Xlhe/aJS1+ofUhKDDlltjcs+Td6q9AZaJREBIIsNJKKVv9jORgn0k
	iBGfZu/bWI2/aCZkIko/6SdH2dlPRDm+UDE9nRoJl3hX0kG2xRwcbwbxkHChye2H5jr3H
X-Received: by 2002:a05:6a21:2c03:b0:3c3:a3f4:5485 with SMTP id adf61e73a8af0-41f2e976b96mr4112910637.6.1797017662664;
        Fri, 11 Dec 2026 11:34:22 -0800 (PST)
Received: from ahduyck-xeon-server.home.arpa ([98.97.38.201])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1a05e47a3sm546297a12.25.2026.12.11.11.34.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:34:21 -0800 (PST)
Subject: [net-next PATCH 3/5] fbnic: Report the FW error for a failed coredump
 chunk read
From: Alexander Duyck <alexander.duyck@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 horms@kernel.org, kernel-team@meta.com, kuba@kernel.org, pabeni@redhat.com
Date: Fri, 11 Dec 2026 11:32:04 -0800
Message-ID: 
 <179701752442.268913.8008718398413312293.stgit@ahduyck-xeon-server.home.arpa>
In-Reply-To: 
 <179701687884.268913.17750237306935361223.stgit@ahduyck-xeon-server.home.arpa>
References: 
 <179701687884.268913.17750237306935361223.stgit@ahduyck-xeon-server.home.arpa>
User-Agent: StGit/1.5
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

From: Alexander Duyck <alexanderduyck@fb.com>

The fbnic_fw_reporter_dump function does not check the result of each
coredump read. When the FW fails a read, the chunk is left without data
and the dump fails with -EIO and "No data for core dump chunk", hiding
the error the FW returned.

Check the result for each chunk and fail the dump with that error, as
the coredump info request already does. A response the driver fails to
validate now ends the dump with its own -ENODATA or -EINVAL in the same
way.

Signed-off-by: Alexander Duyck <alexanderduyck@fb.com>
---
 drivers/net/ethernet/meta/fbnic/fbnic_devlink.c |    8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_devlink.c b/drivers/net/ethernet/meta/fbnic/fbnic_devlink.c
index d749b845b938..f0adb2153b4c 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_devlink.c
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_devlink.c
@@ -464,6 +464,14 @@ static int fbnic_fw_reporter_dump(struct devlink_health_reporter *reporter,
 			goto cmpl_cleanup;
 		}
 
+		if (fw_cmpl->result) {
+			NL_SET_ERR_MSG_FMT_MOD(extack,
+					       "Failed to read core dump chunk (%d/%d)",
+					       index + 1, index_count);
+			err = fw_cmpl->result;
+			goto cmpl_cleanup;
+		}
+
 		/* If we didn't see the reply record as incomplete */
 		if (fw_cmpl->u.coredump.data[index]) {
 			NL_SET_ERR_MSG_FMT_MOD(extack,


