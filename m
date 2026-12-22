Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953870;
	b=I5WR1PLV3H9ndottGl298dAg//LyCKp84qwJmrlrdEJ1Ikah49EEkd5iIP0i2OTyjhU9
	 IUSYkn419o1OJhApGQZCWMNpUjujLhYN8whyIiEAySotdsBnqrsFol5rZy8KFHyRA6blg
	 QkY5DgLZdhRIdF1wk9VgpSSgWM1MYyBxPP6/pBFDbUY3ah5vqU2jCkqBzdVDXyjO36UVn
	 b1sMuwc2nNWet67MP6EdJr/c/bFyzFK6VBSWUPEo/kL/Y18vDsUBItSn3nhc0EXmrO+yS
	 9XVOG12xTdbT6JeFgOQOQlxfIDDzM+tGn9LiUwJbbIYkSxX4vTuzmdbDRD6LCYdGwXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1VGIc9VTa2GPYnhMqHuBrvn5j1QCxG2nX0wM/X/fS9E=;
	b=e+3psokcfMmUNhpetfDdEuE+n+1ZVuluvCxaBzIWbBEkHjh7G4irDDbphceoaoDLeDWB
	 VD67ohNIDxpO6xmLqKsiTZ/TIy2qXvdo5gHphvNEjAHRNmHmb93a/9LZ2Nfn1LPIVkzQt
	 DCTuTVc8Oxl4EWMFBn7EVX/g19GhwMwdt8YEcZwmrsnAaNpGrbn6may/5ah7qdWBNHfKk
	 2O3NdRXhcMzSRJffTyYvtSITZi+mbzDarsvzTvFXY3SiJwVhzAvNcTaYnpMTiPIuTsyzc
	 rP5MZ1YSP2a1yrhag5xJfZlgp/xRbdts/U3o6pRbZxTGjci+s7VtbteXyXKcY9DnGkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ho24fonk;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD2E2606A334
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 15:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD2E2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ho24fonk
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f5a104417eso7039615ad.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 07:37:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797953869; x=1798558669; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1VGIc9VTa2GPYnhMqHuBrvn5j1QCxG2nX0wM/X/fS9E=;
        b=ho24fonkYjUipjwpBjGgT/tmE7Ht3QIYlSguTi9iIVxj1UTKtvhnbYyHI210T7DSFT
         GzU26BblZrqSZmHclqgeKA/ZNvBslEfaJAcce09n83cT9BHnHdr//gytGg38DsNrpCXj
         BdYcULd9P0nvT5GeKgRFDzJm6y9AU46/8wWgzy11j8WIUl2QkPhkH/zSQaebJTqOgjpX
         x1ZQtWuzgT0Q6Oi8KYvL9nEXyAl7ChuCx7JYULUZn+JAibKyfhhEGfWSdCI3mzc+E3wK
         Lddib5ef7s/5WpMj863NWtKforDDp5TJeYnAra5I7DacSbDf720Em7d6ZsK3MQPOT1wc
         hERQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953869; x=1798558669;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1VGIc9VTa2GPYnhMqHuBrvn5j1QCxG2nX0wM/X/fS9E=;
        b=sUUQFerCGkdu1Ups90SPJ2tDQPIjYGi6IavEEThbppQRUVhUhKBFsaQFWZQyF2HVaS
         +0SZTWhRO5Eb7n2H9NM3Xfcfg7TH+Ajcnbrkr4XVW+quyMlNjVPaoaaZNJ1BjfBMlgWf
         TfkRn9iUHLJ88KZQPAqkl9RdExp/+kfsNxZEOZVWTBNA7xOg+oHTIU7SxaxSv8IVaIhi
         8xsoeSE3SjVsLL1jT88h8Se5RARtGXUI45eTIFq7bfKns96zvGdn/EB0lAE0RgCVaShc
         02la11dW59SVFZBvQ5AWXuH647+8DoYAndFjliY/19WOe8wYWL7Cp2fgpsAaznG6VXc+
         LhUg==
X-Forwarded-Encrypted: i=1; AL+hErFTTG9HcVPYRF2DSQjvMl3l/IRFyOPzvQ0IHYCIcCDAcPnI/j0BHGBbUYxXIgomDMt7Kk06HlQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7P7okxz+XeeY+1jLGkR9b5dlGpjhNgM+0g8/BuDLZ0Nsr8PXP
	Pa9xDJD5WkXG/fgbYI0agyJtOf6fxpA1mPSF7U6auzzk1aUjuZD+sDK5
X-Gm-Gg: AZFdTZcCL9HD1BMAZgjsAwxqfZr1Ltmfq6TFaMyLjX1C3s89prSHKFRivw5jt71SRLv
	rGAPrRx9tj1deKBwiO0KSwVWoFjcYfvTK6GOVYvx/CyrZDntc5Ok9JpHMOztZ6r0qL7chm/yU55
	iq1jH0S3QHJNXwP4LarP7BY36EHyPj/8HcN+zJb4gpN2CgRWXAJe5r1OzrYwnkkUgE95stn4P2Q
	f2q8gwysedNCaugE5Wz5z8mGkG9WIe1b4SHG6AwLWnWEHLoOxSULqUw2YhR8slim09eTsqyLBR+
	7o4gO13AovGR48UQXhyMUdPkAbd5BHue75cLJohWyP5pSGVIaZblBOfbVymiLmWBM3NhxEZIWjP
	x9C6M1bZBbl4kq8CL3ZEyWgQnN04SvnQGdIhvQSQIcdIG7t6lqb0f557pP+yk1SrJumN96maYVR
	IFbxK8qQL5i9fln6vLYAj835HU3rpeIYAP49S8pQY1Wncp0YGAx2phYjAJdwvkoI1+AhtY4d61Q
	6SNkX6gOAXemFlGEo0XeWQdSrrP+cSTv2x3NUT9ReogZMSFCRVZfiX0wpe0RbHAyFZHO90O8bTm
	RdiafDAKm41YqiNRoQ7rUS7KOREZJI8Hamt5sU+h0YagVZb3b81ONopXr874JZtrc/p5Oc2RLp3
	VcdnTuRodz6X7YqXXFGemQcsqW4a6R8/Jc29nTpSuPLtHeRH/+xnErp8=
X-Received: by 2002:a17:902:c94b:b0:2f7:64f8:461c with SMTP id d9443c01a7336-2f7659c8c3cmr25843885ad.25.1797953868944;
        Tue, 22 Dec 2026 07:37:48 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f73c617507sm43188335ad.76.2026.12.22.07.37.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:37:48 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: ms@dev.tdt.de,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com
Cc: horms@kernel.org,
	linux-x25@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH net v3 0/1] x25: fix slab-use-after-free in sock_def_write_space
Date: Wed, 23 Dec 2026 00:37:39 +0900
Message-ID: <20261222153740.522-1-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221145751.1143-1-sid753855@gmail.com>
References: <20261221145751.1143-1-sid753855@gmail.com>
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

v3 (following Martin Schiller review of v2):
 - Moved fix from lapb_data_request() to x25_release():
   the root cause is that x25_release() skips sock_orphan() in
   X25_STATE_0, X25_STATE_2 and X25_STATE_5, leaving sk->sk_wq
   pointing into the freed socket_alloc.
 - Rebased onto net-next main (73726e7bf8e, 2026-12-20)
 - Dropped patch 2/2 (x25_sendmsg NULL deref): already fixed in
   net-next (v2 change, kept)
 - Marked target tree [PATCH net] per netdev process guidelines

v2:
 - Rebased onto net-next (was ksmbd-for-next in v1)
 - Dropped patch 2/2

Tested on net-next HEAD 73726e7bf8e (Makefile 7.4.0-rc7+) with
KASAN in QEMU.  Build #47 (unfixed) crashes; build #48 (fixed)
runs clean.

Hyeonwoo So (1):
  x25: call sock_orphan() in x25_release() for every socket state

 net/x25/af_x25.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
-- 
2.53.0
