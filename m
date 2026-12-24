Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115614;
	b=D6Xuhz2ajYG6CcjPfhO1572E3iFTAiTrOfsdOBQkLp5+rDZuZNbMN1xjUwUIHuKCXrYd
	 h3IqJcteoamTvaAQL2DyOPHzkyDkkS/dzxa+JZrXAnR/qY3eW67KEr/G1Cf3TW7zMjYf8
	 omTNWxsBPV4Hg5KL2SP2/lSwsYPBdJ5noHmbl+opgDNduHdGi10r41HII2+ukHOFP3B0R
	 nXYbAs/jZTogovEbdZFlMmN2pgPZbO0ShqFB30k5nc033M8mSRzzwT5MEpYT7YUwXJmuQ
	 vYcfC4iBS1YXrIOjQdO7PtCezsOokolD27N6Tvl3PZ6/qnvB65cqCFqSNTslyRrbd4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=KtDrb5uYPhd8Q3xy/rCVdLFkrk9P6SYgn0GNreicgbc=;
	b=uQIlU6U5HrdT5grWovceKMBnPhSkYbw2q4oqCzVS2X7r6HLjZ/l2k9immlMB5hmXvZGF
	 bwsr1JVtMgmV1/ZoPcyhg4y2c6MMbZ1J2S/aS/c9bRQH/hZnZHdPAnDic/GGqBtaoNUl7
	 q85iC9YtgHyUTT/6xDYobd+a8L/0P1fhbqHo5brdu9vDeAnDBcI3MDhuPH2xryt6dbs58
	 xKeY3QdO59gKvPz4ZeU9m2cphYFUG6s2+Fefmtj+FAA+0lPgeO392p5WiLCERUpXj5L88
	 NZuQoFHG5kH8+QeZv5NLTDwX3b/sk20O3dPcunQyUN0NE5ow6cfyO1NDqu3a8rkmysg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0m/SG2Ok";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F825606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 12:33:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F825606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0m/SG2Ok
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38aaeee5faaso306584eec.2
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 04:33:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798115613; x=1798720413; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KtDrb5uYPhd8Q3xy/rCVdLFkrk9P6SYgn0GNreicgbc=;
        b=0m/SG2OkF0cTAvVJvmivpGu1V8fdRmDaVSTP4Ubnms9LFpA/7Lejfm/Jwe39A2RPKY
         AUzqtflWYH+76Orn3VEcK6lqWDMbo7jwLCo1V30hEVT+DmDcEgnXuIG1VoFDuQZLixs5
         g374FUkxlOlFV0+RUQDUS+kTLuKA7n5IK5h2yDACFCTY45Jq3DI7938h4FwhBeApzdQ7
         2t9IFPS772WT+0QZd/z5xpdQ9F90Z6ulnu2j/YqskSQ1nm9kh8XN7zPomdAGJ4ksZLsb
         FFRXeooE6V0jHR5YjfLAFE+2Hpr4dexOx2+tmqppufeZ41RIAyMfikspqInYOvXuZ9GY
         ZKBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798115613; x=1798720413;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KtDrb5uYPhd8Q3xy/rCVdLFkrk9P6SYgn0GNreicgbc=;
        b=CakstZ5tNXMKLBRdgGGaRF+F1c/qS8eYBUvTpMbGHyF2Qvif67R13FQm2CiwxIoe0S
         ddmp/MktXoYfaf5IPpeIijN+0PBL78Y3FZMNXVkvWIT8/hvvBInPwAyTH0CtpCnPcIjG
         Pw24AbPUY/v4hWsHs3+1pxSe2ETt4QiX2dRaRWJ6yJkilzunL0gQsc9IJhGomF1Fo8XC
         P5++I3/85zOgGo3Iucn5sAgPBu/PdLYtlPibpE0INNmRkDfOPn4BsVxTQgsKNVdQXxPO
         Oy1PBSxg5vE84mEKcRi6XVw2wMp6c31ROHR35jeG2H3f52eVGfs4EUqV+wmIYUiEkWtD
         MYMg==
X-Gm-Message-State: AB4q+uGBKwQpzpUYsoyS3zi68T9IDKGdXjkPxC/vafPuU7sZAIls2ZX0
	nd+t6eaTH2rm82BaiKMJk9aN9eF5JPfYRrAzggzntYaodKdt5xFxcOY3wbUEfk8F+Dc=
X-Gm-Gg: AZFdTZcjkwDy9/WbrEFcZH+6CalseJ7wgr7quEomeBihbhVlSyAj5DpRtmZlaPADAJB
	lMUY3ehDTqO/2ANQ66LYjFAuExpEjxqFcnL5uy1AzxLfJjlBk5HADwx280JykRBgwa0+Wt0JeOw
	5wQNfubSRNyKzj8lvuNZko5gAUU81zZTN/duPqQUa3tF/gm1xjLuzfm+tU+P3c8RdPJyrKMz9s1
	miha6jC8PfY1cOZ2gFwtRP2GMW8zBywq0/W4btprIBY7rosYf97NpptO6tZd7Y+0unavDhPi7m1
	tD3SrT7JXE6ChuYVZjmIOwU26uqggjYrxxm+6/WmbtvxWewZAfJ906VgQA5kOmKZ5aIba6oZ//P
	toT2/Tu+XpwkWZRkqPgi6JmlPzCIzaP+OhQojS8WaMvMak62IjKdbgv9sHvADnGNaITTJ/Oowms
	yoYPgxrGanxuvb3M4gRa2UQp+Ge7y1OF7mNj4CnPDpg/qKT7GJL5jZEegIOd8/pG8+oC4FTVXHr
	Th7e0efRG0yOUhaoe67o7ySV6CqiwY+LSVihLJw77eV22xAe9ge9978e5VN4Cwv6NJjKHHOrtd0
	l/iboBWnfIl+klDvYXRe9g4OGA54JdR/3ozeYG8RluDJBt4sqju88AcjC8IFVJja43vxk5rvlRu
	atjt+buYj+glC8GthJ6SQoGgyb9JZ6lI7GXWlfxCGVWbRl01Ym0V1ljPL
X-Received: by 2002:a05:7022:b150:20b0:1b7:721e:ec15 with SMTP id a92af1059eb24-1c9afd5b5a5mr10364198c88.0.1798115613199;
        Thu, 24 Dec 2026 04:33:33 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm49850246c88.6.2026.12.24.04.33.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:33:32 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Aaron Conole <aconole@ovn.org>,
	Eelco Chaudron <echaudron@ovn.org>,
	Ilya Maximets <i.maximets@ovn.org>
Cc: netdev@vger.kernel.org,
	dev@openvswitch.org,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Paul Blakey <paulb@nvidia.com>,
	Yossi Kuperman <yossiku@nvidia.com>,
	Zero Day Initiative <zdi-disclosures@trendmicro.com>,
	Aaron Conole <aconole@redhat.com>,
	Eelco Chaudron <echaudro@redhat.com>
Subject: Re: [PATCH net v3 0/3] net/sched, openvswitch: fix skb state after conntrack defragmentation
Date: Thu, 24 Dec 2026 21:33:07 +0900
Message-ID: <20261224123309.28829-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <20261221222319.9125-1-z2ad0nam@gmail.com>
References: <20261221222319.9125-1-z2ad0nam@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Jamal,

Sashiko found two more problems in v3, and I could reproduce both.

1/3: when act_ct queues the first fragment and the netfilter
PRE_ROUTING defrag hook completes the datagram, the skb keeps act_ct's
nf_skip_egress and skips the egress hook of the output device.
It could be fixed in inet_frag_reasm_prepare(), keeping the completing
skb's tc_at_ingress, nf_skip_egress and tc_depth across skb_morph()
for every user, or in act_ct, clearing them on the skb it hands to
defrag. Both work here. Which would you prefer?

2/3: on ingress there is no check, so a first fragment from a tun
device can make mirred send the datagram out without an Ethernet
header. I'd save the length mirred would push (mac_len on ingress,
the network offset otherwise) and drop unless the reassembled skb has
a MAC header of that length, on both hooks, as the OVS patch does.
Does that sound ok?

pw-bot: cr

Thanks,
Sanghyun
