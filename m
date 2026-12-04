Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409257;
	b=KFVI/H2YW+9io3/0xpipbpWT0r/Rm+MZ4WBa4upKsQlr4vZoRIUPrXmlXH+d9T5RPnid
	 oY6D6RqtWnpcthKKpamjzRVqBjT/GlfiYhoVl6pOHxPaq7EezOH1pbjQzsu2hiyfOXuAV
	 bgCyM5nbjqSYJgwvfoB8Q4YWVAnKLgvsE3xxDYv5spx/YSWQBB1XhzYYGp/b803U/787L
	 8eDsl5/M1Jab+ZIBND2CQctIcabxhExKQvDOeuBH4+xdNR9gZfaJ9fLMdEST5YWE5y+1m
	 USwgq/p6CYv4WQ5jecdZaYkGw/BqiVQT99PxInuFRmTWflD/vsOIQT77OgHXOilhPnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=DQsYoqjx5lXi4aY8Z4tMEK888jpypY4KyZ6CgDMGFH8=;
	b=mJEFYD8SkUtaJbM2Gp4wizF9Nrdu9ldcEeg8Lr7YXNz3GX3qHzL+e9fdwfEPQ8EhytgW
	 mLU3gE+JdC7FF79PfVmPEDZNsj/Zqd+sEsk7Y7CCDMwWrMLFk48rUaj9DGJmZNfgJZZXz
	 v6PK8OsRf7Wigdzhk5kKfmRmB3pdjoE3k4z+16Sz7jE4moUyN9zHz/WE1KaDyBNN9rcH1
	 /kmVMOdZ8apC5kPJyIdoc1k4oYBLDsCs5x3+aAWzCw+DSWjMx+eyocoLzgKZjyO5sz8pX
	 M/xAplm7KT/xdHKfjRTj48hG5dtBqBdo3ac+jNuHxg9t46SNv7Sqz0/YYjEf5G6ekCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KteFHUsD;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33178606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 18:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33178606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KteFHUsD
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f11330e550so8131175ad.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 10:34:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409256; x=1797014056; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DQsYoqjx5lXi4aY8Z4tMEK888jpypY4KyZ6CgDMGFH8=;
        b=KteFHUsD92IerfgJlDToFoUTnYqgOrVBjLqO0HiZJhpRFPVLIny8PdAyJB3PV0ZTK+
         lRCqdP0zY2bK+bbuhuTxOHIZDkCDQgEsAv1uamEl+8T2hygbg33F8hEFk90uhGOiILki
         db26vWUlMeXw+sQKOi1lYJNG4mLTztsXvxQUTj0RJfJkaNoNdyme7zhrkIHA9I33+Arr
         caSueVk2MW9ngix06AQWs6lsSFZg3TFkNainQkBavsLcgmbW4hLlXpp5YvwFRd/gbF/y
         qRTbg4KuOhQkgeMG+wcFKnKtxYccT0vAkN96mNx71gv2aWwdA5TLYNtdGXhQ4XCDpAGe
         awCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409256; x=1797014056;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DQsYoqjx5lXi4aY8Z4tMEK888jpypY4KyZ6CgDMGFH8=;
        b=hZ9nk/dnu4esdHF+7I0kiLPIytB5zEkA5aAMMLZD1k/SCRiURrSA2i/2nXK0Uk+94Y
         w278+ah42zWeBQAmFDHmAiQpGPk7mue/mYF0y7GSkuGZ3ypvu0LaB5VjvJL8OnnMXjl8
         DWxAtektP9ON0uUzbEcij1KDJkAKxj9QyN0MGu53w0XFQToXVXtT8+CFEfDSVnoz6qph
         ucxO8yRMAmS6CyZ4F5U0yxtBvTXn9zSKu9ol4+yFtHOxaXsj+Yw5HzPCovBO7wBjbrZN
         8n9FE+8qpzIO9oPnziHFGka/dwaS1+9QuPr/ViQmxGnM8LHS86V8CVhr5Jc49hq9p7V9
         NZvw==
X-Forwarded-Encrypted: i=1; AL+hErFi5T5oBWORSGWp3YWYNgeudpNnG5zALG186DEU0696Om0IQa4LLBOgE7ACYfrxlq7a31+7+KM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3mWWa71stqdXN7X3pxnwRmwsyb9QYTedVYPtddfoMBi1fINjc
	9invzaCp1KSNaK4Yyoc0giYwtd4ah83NGp6VJalEUnlqAUMDTTYSaHed
X-Gm-Gg: AZFdTZf+HutYgtrikzanBy3crFbSY67Pgl8ksDIxOG4XwFTyjDYSriUsjS1wYOHsH2L
	S7+EU7FXAWZOvOSOgmlV75oKOb7wcV7G9onQqgrBSXNPjeUSS79ZFVKg7HC9bBDgz5YjJwHf+jV
	RvjlbKd+eT4dXXEA8fFzKlYcUOYybKnkmQuIi3oIOmJJzCTHfwkGr4NLut4PwBdBtTAWYG+xjkI
	5MQBhrML6OEusevk+vz1fQ8sgJ8cu2xKudfh4GWGHvYJ6wRTdVny2+lX8tFmp5zcOoL4BzTjIib
	MgH7k5IysCKamn3khhq+b3U20ac9AHfz978aUxyKX5H9GPUIeBo6DfT105IalwKiP8aziQ/tYBR
	00YHdCiXwlagRJQc+BdHeKZj+0se1mSGpUP/OzBxvGZYcwgzJRAoKl2MGoxOBBQCIT0/jB8am1H
	FsQ63ALVz0YaFfbkc/i2LRaqnXnnxfECKDjCCdgMNozL81gij+n6asNsUVv4Mkw6tfuyZ6OoKe3
	HeW+SidowXnPw9V8lGWGLHiTqu+PetfI1aaY6v1YJW6EEROBHzRFPTkA8wn1mK53Fg9KRMrmK3g
	PplkCr13PYVusVSimE5yxdkKYybzX0f52KahPaED4kod7jrukX9o1nxPBIo4T5KTiFd95T+nSFp
	h0OamM2LpWrK5uU/SrvvhwXFz5A8eh+ckc04nCldk552ayvFBcOW/jac=
X-Received: by 2002:a17:902:da91:b0:2ed:cb6b:8b96 with SMTP id d9443c01a7336-2f1ba15a35cmr29946085ad.23.1796409255945;
        Fri, 04 Dec 2026 10:34:15 -0800 (PST)
Received: from localhost ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e830sm17070685ad.3.2026.12.04.10.34.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 10:34:15 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 18:34:15 +0000
Message-Id: <DNC5XMYPEPS1.19MK9QZPQWKF5@gmail.com>
Cc: <bpf@vger.kernel.org>, <edumazet@kernel.org>, <ncardwell@google.com>,
 <kuniyu@google.com>, <davem@davemloft.net>, <kuba@kernel.org>,
 <pabeni@redhat.com>, <willemb@google.com>, <horms@kernel.org>,
 <martin.lau@kernel.org>, <kuifeng@meta.com>, <stable@vger.kernel.org>
Subject: Re: [PATCH net v2] tcp: Skip congestion control updates for the
 same instance
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Paul Moses" <p@1g4.org>, <netdev@vger.kernel.org>
In-Reply-To: <20261204064347.1236840-1-p@1g4.org>
References: <20261204064347.1236840-1-p@1g4.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 10:44 PM Paul Moses <p@1g4.org> wrote:
> +	if (ca == old_ca)
> +		return 0;

thanks. lgtm.

Acked-by: Alexei Starovoitov <ast@kernel.org>
