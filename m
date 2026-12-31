Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798753259;
	b=RSWokrqa5lSem2iAoUpYYpfOi/1Yle6ieiUhOOupCtkyk0IVBTU6WPhiks2MVPDh+KDY
	 l6qKp9EeqGBtBUEW1zwo2StgmlpM36vebLXsWKMXwn02gJeBxkxUMtlfy1q0aUpmMCw7c
	 HgPnaM4JtBFTkgqRcNj6gMFxYat4Pu5IZhw9ZhHgojezzOSIEHpYr9oKsCLh++E/Fi+6j
	 jEl/3Jp1Hc5Z/EpWy+RJr6lGCXA8AIXgIepULfIh+dF2tjJ4ICXwxfXGNqZ9y012TrcFU
	 cJutsMCYKpLR4BHutSbQ2k3HVPTFnpyeJQVsYTfgUOHj6pGI79qjHc0dRw82QHiNXGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798753259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1BDWvgN0EC2bJZdHJGZWbV325zd3pSk/+aUXDZcOGzU=;
	b=kGlZgT+Thw681rZ4pNaeASNa5bJM+oupBuI8hoU1j4Lmhb6KOJEsotUvHOfdIjKTCIhh
	 cu1+c8lgo2otQd8zRHcFHkNgfYA7RiPRREXvEFLXAm44M3zUygjHogRutK9teY6rZazLo
	 6KtMDiuox3wVOKj3zIIWMWixA/tDV8BwyI9vf5rTpCJovCRYOGj0Xeg/T44hVZ6Idvzup
	 jUds6LdXlBI0whHgyniTd+4CyuN5FItFj3WMeUXNyH2CCZtITf3KG4lDOcCaa5tx370OC
	 Fb26vIWfFOSRRfD4p+PgGMI+XBnj5299I6vtlV1CBDipOPCUFeF5HHR/CkJrLKTL9fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GPUuh2qD;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C444B606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 21:40:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C444B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GPUuh2qD
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so5233129c88.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 13:40:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798753258; x=1799358058; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1BDWvgN0EC2bJZdHJGZWbV325zd3pSk/+aUXDZcOGzU=;
        b=GPUuh2qDvfzE9MUNPVdM4/B+HB48Brh2eeLGRQMxilI0Xvw3pQXZcGlGkr7PDCPn6t
         1AK6qsyB1j5b3zL0BXbnHf6bBSbTBV4vtW2Q8jNQ8wStWAKQeZ786YFJSme4Q1xclCxv
         +DuZJURXh3/LRB/V61Uzcr0XPHNJig7QSUKllHkRPump34NGhGOcbY7eBcaYQ2+oHTrq
         y4Fp3WWzZrygdCTo1P1Hajy5sqtCFvnOIaA8wJK6aRWS0dLCmAP6etU60FGYOxbLuA5/
         YMZreIrAcl1xhRzyMIL4Q7Ges8+oQcX3sRbyYc1H9ZyRVHDSo8xdY3F8bhyibT5eO8Iz
         DABA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798753258; x=1799358058;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1BDWvgN0EC2bJZdHJGZWbV325zd3pSk/+aUXDZcOGzU=;
        b=fdz46CkAVeKvwYyvhe80tk664tDd8u+qcjrtEaUBPGeFsKcMB+06ZIP9KcgqWA43wH
         cmaAGEvpB2Q5cxX09KrgKgaFTqrJGfMfJZmwm+lZEPf8W8LctB+Y+mQV14FsKs0XYG3z
         E+RnaHdx2/RwXf4TnABLAl4x84BD8GzKpaYPjrhDEGL+dzIQW/cpDM1jWKKqRLJTIQ5X
         qUDNGdCL8xa5UqSRNbKZNWKdhLaKn2VQGYeU91DmtK2F4XRyWCoO/EBLTZ1M02WI628E
         1586ihjNDTAWQa0/70JUE1/YDbO7S8D/FY7sbldROves/pWvSVlW5cP+PQKhaMIZPR9a
         67Cg==
X-Forwarded-Encrypted: i=1; AL+hErFNwiyF4Tsm2Tyw34265NG4hvSavBTOWEUlllEem2i+0se4oBjUi4Z5/C8UyfJzoLEz8ztziZ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnrpGnJGtJfp4ijjtYLPybWlgwocNFC0YI4RGzfGJOKfuj+2hr
	kFCOV3rj4rcIk5jogJ893NxpcZQQPCpGt3BPPoIASW8xsecB9n7a/ysq
X-Gm-Gg: AZFdTZd98+Tk0N07ZHAo/mUbi20Fw4qSoLEvyxsgOdP8LlKajcLendud4Z4GUyorbnO
	YQi02uEMGUC/bOucbzxbdTEiu6JWdKkX+ZQMRsBxfD+ztTOvZwIBMm2/X36b1046e1Od+BgvBRn
	h4BNAa8XAqNNMD47ZaB2Pptj4qff7x6KogIC0jwkduWff7RFXFkpgl6qoICU8Oav19qDyPGe5iQ
	4TL8jPAI9yIc+KI9IWNTriIejH/oQET8GuVQy3epil2KBxFxtxguW5v5Am8AsAKI3+wVbJsjzYi
	a3E12Kq7NAnBkpbflW6irDBTU7cq5OrKCvSxf5UpNFDgQ/R1BZMrgzxn3maWN9m5suwhL+U+ggF
	EuASu2mWFUE2Jtaulfe2fRRGa/nAQNryQ2PSKwkCx6dBEReS7+sXivO2W3QD3CfOk9JbR6sWyK3
	g+/4xFTcdoDHi1lNYwrs84Lvwm3/zPVJ2sRao7j5fkBI0ltTQ/0YbaUU0XM+Vylomo0SDHp+S6K
	SPBK3tv5QlcqplUtyQqK/b8MQAB+pZhusaQ5rW+BRxktCJkGdHDc7WbukMAD8R/ksU9bXiTC6YJ
	eUEO0g8wYwXl1AX388hFlNdKYFBYH/skMrQ=
X-Received: by 2002:a05:701b:464e:20b0:1bb:388e:31bc with SMTP id a92af1059eb24-1c9b40ec13amr26147351c88.1.1798753257810;
        Thu, 31 Dec 2026 13:40:57 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm99416314c88.2.2026.12.31.13.40.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 13:40:57 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: Re: [PATCH] xfrm: policy: keep held skb alive across xfrm_lookup()
Date: Fri,  1 Jan 2027 05:40:49 +0800
Message-ID: <20261231214049.3331667-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231202859.3225436-1-0xbeac@gmail.com>
References: <20261231202859.3225436-1-0xbeac@gmail.com>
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

Hi,

This issue was discovered with an experimental static analysis tool we
are developing and confirmed by manual code review of
xfrm_policy_queue_process() and xfrm_policy_kill().

The patch was compile-tested with W=1 on x86_64 (0 errors, 0 warnings)
and verified in a QEMU guest with CONFIG_KASAN=y by setting
net.core.xfrm_larval_drop=0, queueing an outbound SCTP skb onto an
unresolvable xfrm policy hold queue, closing the SCTP socket (which
does not set SOCK_RCU_FREE), and widening the race window with a kprobe
at xfrm_lookup_with_ifid() while deleting the policy from another CPU
(reproduced the pre-fix KASAN slab-use-after-free in
xfrm_lookup_with_ifid() and verified 10/10 clean runs with the patch
applied). I will include these details in the commit message if a v2 is
needed.

Regards,
Yuansheng
