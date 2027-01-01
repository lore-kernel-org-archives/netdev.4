Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798806132;
	b=ORQvB0zJaNR9cJoYP/TeZFzSUgDn2LQjWeiIyBqZU+Z5u2QsjI5fVXm/2WT9FQKazvMz
	 LFXsj+OiXJ3wAELJlKVUVrwfwLRYx/h0fkiHMXKyB4gXdykm9oral4k7ZwKVTy9af6sgJ
	 omK1RM5yGpKfsoDuIOxp3hzOzYiCep3SzWffCQhQdoems3kbC8s7pU5AqSQioaVQMfWVm
	 MZjAZBwB4t652h0O1VHT2SeWEGgCkIl4ZBoIsmQqAJxr2SqNCHqevBkfNQD5EgTbT7uHa
	 +Dtw85mE1kvZyx7U7s5ykGpl3pp3bjlwx91yJi0bGMbDeY6VkYqCBtE/srhcEnumBSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798806132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O+SHiHSdDZ5KzyaSpW68ZcwXBeSe3AdDdGHVXJuAHr8=;
	b=5bSzbhU6itk0N89HHAudsDTDmbMVZqwGNvxpqGafmAiT3Mpi0VnY1bFXbmEiYO7o33UM
	 gIw1zfFX5SXp8q2Bs/LKH9DveemPsCWBIvfK7Itz6yyg6t9nDBcc72ra9zyDjGxUoThSM
	 UoRko8iKkVwWdDjouDc2ZZbBABPf81DyhwDz++L3TajpXUGZiXkYG6AB+Cg0kJ492r13f
	 ruLnAYKjjCJTF7y2X/Sg/aleWN63UtEBYFpWObnQ70MGRmgSeBM7d3tpVvH8Jgq1+4FMN
	 EcCoIFlpHRLEL+cWr4X41pBeXp5Yl7NP4sUnXt2vbZxC3shUKKLv1tSn+aKJQK+EWjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ocQ3JOdN;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B674606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 12:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B674606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ocQ3JOdN
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38acbc73b74so8383616eec.0
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 04:22:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798806132; x=1799410932; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O+SHiHSdDZ5KzyaSpW68ZcwXBeSe3AdDdGHVXJuAHr8=;
        b=ocQ3JOdNZHLMwo6YY7ZGJ/VYZYoaEvinstE2YgLHlFEfyj+bw36nsqc3k/kMOWOopA
         wpuGa1//mp+KMwSYzwyldYPSkKFF08T9MfvjnRA7XMLC+kx20zS9FwE3EaQpt9E0f6GT
         P04T52CsMdUsWLnBJqY0h8WRYr5F74gcaMPtP6iGQoSCZzTTsfxIY6Hlu0rXBJavO9qg
         0Ssv394hyX+L3SqFKfPoMYCgtJfCpYlQZ2+zcBsvLHPQII/Ss2pO2/tB8J6++z3awsfH
         A+z0VXLyZtljnFL4Az7H8EBWUZughUi4AKqLE3fmVfiQYfRrlN54/ZQcuVxF2GkIZI6f
         BgyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798806132; x=1799410932;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O+SHiHSdDZ5KzyaSpW68ZcwXBeSe3AdDdGHVXJuAHr8=;
        b=tbvDXSY7nPeEkazN7F+2t++f4IFvqU9afQ/B8Nr5q+QIkCkp30zWpLcpMCBKZFIj14
         /scDHQ0CHvEPYzrDwMJIVTMOpXpEq7CzGGCVMWcubzjTlCJCotDlIa/5hqdwLeZKBokR
         1ZGyGj47dbb8R7Ff/gibfIC0D24D6mF23cXSFXx0bXK8oLX5G2wREAJBoElw3tNDG6wJ
         bz/GP6oLdSgooPJZxoxUs1H5FRqmIgkVOQrzuyOeDNKcaj1T7rXawgV15WeIdyPvshSM
         subAKZGZpab5j7wbzQt0AiGCPHTAUbSnvDJrTi6k8kt5k+DZRCB8ZB1rmcNkaugGUNrA
         zLoQ==
X-Forwarded-Encrypted: i=1; AL+hErHYSqHcTXL+aV0jxpGeare8YMdG3S9kc3QHW1plzZA11v1pKlvk1OL2jn1ODltpVYW/OyIWviU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgm9OU7Ki4jSyTs/FWA317EB2qcm8E/pvV3wMofHXLZ3TF6/LZ
	Pt64otHjOrWRhYW3vlv7eXNmmWFpC3iRAkp5w46G/lVwMKJuvrmy926l
X-Gm-Gg: AZFdTZeWi8nxtz8F++ytB13Myiz35fTqny1IZBPVftdNwW5vfaHc3S833XgGlqjGv50
	8cde3gqkw2cwaM1fWku8pOuXjm3mfPz1r7CAM/jfHJJ5EWd5kmR9yGqzDZP2GWFEUkBsinZfSf9
	lJ5vJfi1q1Q+atEfXW4EafGbtMwGPYB104+djiO6x5ggCx458BdPXwVXXR8zajn2AQhJbxe+pTv
	CmqSFgKOcr3l+ppE/5/WWxXatP1OZiIMD7Wg1Xi0SGlKQWwY50Qq4SBYr8uPU6Nq97QVpO2kl9+
	gttKdr8bzUy1r2oRXt7MCZHj/LPLwjLtt7vq5oIFfHlL9sHRlvCt43smfGFIPJcpwX8vNpIDJo7
	NGzbM4tReGkVUjHaXhLynzY087G2METsprcZCsFvSWQlNCUFCcg2bv33uXlr73CKo6gEskdferS
	TH6QtGeDTN59wONZZKaAgpy4y6+4X3AcUK4NefG51i723hFysqm9Hlfq37733flCK9nH56pJhXF
	lDEHm5MAwaPZWDhQkRsCQOxz3sBF+AbE0qjMWlw58ua+jgF5HuUHUer2XWk8iukfp/BWgA7s952
	RIBlwyHOrZ3k8ZwMI6D/oWAcxTRYxFeH1P1X58YtGGfWvd2h3fYM+vSx4Rcz0dtSSOhDbVI/mMk
	=
X-Received: by 2002:a05:7300:b597:b0:38a:adc5:4053 with SMTP id 5a478bee46e88-38b27a7cd2dmr52065043eec.12.1798806131621;
        Fri, 01 Jan 2027 04:22:11 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.220.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm67312165eec.21.2027.01.01.04.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 04:22:11 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org,
	Aaron Conole <aconole@ovn.org>,
	Eelco Chaudron <echaudron@ovn.org>,
	Ilya Maximets <i.maximets@ovn.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	dev@openvswitch.org
Subject: Re: [PATCH net] openvswitch: check key->eth.type in execute_dec_ttl()
Date: Fri,  1 Jan 2027 20:22:06 +0800
Message-ID: <20270101122207.300432-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <willemb.174310ec4af69@google.com>
References: <20261224113636.647440-1-zong.carry@gmail.com> <179845822092.179043.813218919917208472@kernel.org> <willemb.174310ec4af69@google.com>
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

Hi Willem,

Thanks for checking these.  Both new findings are valid and are fixed
in v2, which I will post as a new thread:

1. Shared invalid flow key (push_vlan, push_vlan, sample(recirc),
   dec_ttl): clone_execute() now clones the key when !last and the key
   is invalid, so a nested recirc() cannot mark the caller's key valid
   while the caller's skb still has a stale network_header.

2. pop_eth on an 802.3 LLC/SNAP frame, then dec_ttl: the key refresh is
   now inside execute_dec_ttl() and limited to MAC_PROTO_ETHERNET.
   MAC_PROTO_NONE packets still use skb->protocol and keep their
   network_header.

On the issues marked as pre-existing:

- CHECKSUM_COMPLETE in the IPv6 branch: the bug is older, but
  double-tagged packets now reach that code, so v2 fixes it as well by
  using set_ipv6_ttl().
- Stale network_header in the set and output paths: this is a separate
  bug in code that this patch does not touch, so I left it out of v2.
- test_dec_ttl() coverage and the key_extract() kernel-doc: also left
  out, to keep this fix small.

Thanks,
Zong
