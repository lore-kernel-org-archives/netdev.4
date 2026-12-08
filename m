Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722407;
	b=rNub8lAEjYLW23KPVdubPDgL2J/cRUKsai2Ya4rWVBuhIFm1TCfoeRWVvRpIpEDhAMhD
	 OAUVA+zw7jHRbwhnFLyU+rxo5eH13XRoopcJc01Bl4iTPG47pq2gjGPcL/FzjEOnmnE0s
	 0UocDLyB2ydT8DaHmt4oL+DTvMlaEkR2AkMlVSGClQRxUloAoTCnNQ1inxHLkyCbmuy8Z
	 kl4S2QzkG+TkOUaVyrWjohj63m/HACBYU6NmaaEZlauNGxzieGW3h6wDQcj3IHfyZD173
	 JD8O4WfaaTKc3VG8oSEZpvxQhouWWQuINgcY80J+nmYXR4RhG4Iq2kjJUgmajB6ACzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722407;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 Cc:From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=YgfPbu/xZJqjKZ/hXnFqcq3HLTCGlwBEWIi7yg6vBeM=;
	b=O9/zGfUij7fsk5gFCdw5NZAaRBZdVKAFUeJ6yIeNiWR2mC/EmPnJ+MZwPPDUOH4Yks2y
	 gn+IidbPbpywBFUn4ZYvB1kCciJgp9of37qmRSFzWenErlCRWvM9l34/gcRTR6qnZX1gB
	 GC3V9tyvJoYMYBpHwhNHbG2+QfwK4vxmPQ95rU871/GOw5zNnhQffoafm54ZKeOmRzK9K
	 c3ASx4Dbr308OFhqfRwaOMvzOuiZh8n9Fk6IiEPHjf5L5WOMX6h9Vu8KQki0Cf5W06SxC
	 msWePICO0cYf7SEWOvh5OHNRMUjc18LaryQtfpK7drOD2ul4Da+N41UzF3NCIW/Bkxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eOhIr2En;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rAAC8IMt;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D45F606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 09:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D45F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eOhIr2En;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rAAC8IMt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796722406;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YgfPbu/xZJqjKZ/hXnFqcq3HLTCGlwBEWIi7yg6vBeM=;
	b=eOhIr2EnJlH2/dPfdD8hLYZ9JsIfUFDq9tD1DVPZxBJIWTAavxbyyiTk6eGMtsDsO7aauN
	CQFQSszEBOgrkl9Fmtr5xtfS6QP3Ac7JMx8KSwcncZKT1r5IkI/nI8fKkFfgWBhK5Q5v6p
	OiKWjeGN+Ori5RBy979cnPHvYVvVOe8=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-114-0cVwpVRANRyDOypijq1HDw-1; Tue, 8 Dec 2026 09:33:24 +0000
X-MC-Unique: 0cVwpVRANRyDOypijq1HDw-1
X-Mimecast-MFC-AGG-ID: 0cVwpVRANRyDOypijq1HDw_1796722403
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4aae099f5baso2451239f8f.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 01:33:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796722403; x=1797327203; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:cc
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YgfPbu/xZJqjKZ/hXnFqcq3HLTCGlwBEWIi7yg6vBeM=;
        b=rAAC8IMt9keAWZixfa1Pn3ewVSTnWKPr5ZbxoIJOOm81w7cUs3Vcn54qHD5caNnJ8g
         qv8ThAnM6TmdqLQ17GlcJelOl38X/gV8tCGxVd5l/QCx1C1UcEt4CAgDZb5c4mp3QfK1
         ZQj4U3W078r1yG8OZBEEbzjFpel+yvWopaLL180EJgciBIWPyLhiLFdlxQBClEx7JrW6
         V38s6hKENOSC1I55zR9YCmEwkE/TbultH4jZYMYFCbkIDRzn88UQ7OgDzaBhLzOdlSAC
         b171ASUQBZ8b1krKly1Q6//7IwbDKF5mkmcaJLvKehK6qdEO9WqT/mNI0UUebUFj112c
         j2EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796722403; x=1797327203;
        h=content-transfer-encoding:content-type:in-reply-to:from:cc
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YgfPbu/xZJqjKZ/hXnFqcq3HLTCGlwBEWIi7yg6vBeM=;
        b=Cnq/rx+fsPv0RQiLrMTbC5mjSo15o9uwZmTPgSL7L3I9rY9oi3gxW9AJub6anu1dze
         sJMFsasxNvd+JrUe4P76j2g2eaqFQvYyaqbFgz2bxt3ofrwQU9bEyJwYmT92zE2x2sy5
         348UCjm+yOfkr8ro91SUu3RRhBpBOEsBleuXviLd93xRhQFyurTrM1NkL4MrsDtObuJQ
         LbTQwh9GxkbT42ZcdhpQb0nzqkVRlZRJHtSgT8Jia8aHt7BLpXrQ51L7K35BBjgQ9j4f
         j2kTsZXLBiL/+Nc1xjBaJScp4KIk4Yf6hJdsTpkKPm6ZlgcMTIvFVB9u08ICwQ6qdncm
         eC/Q==
X-Gm-Message-State: AB4q+uFKuGTCSR3+kJui0VY1YdXvW7o6WCH/010JaqcbHgxmpqHPq94g
	w7BJgca3tUzrG4u/ZIf4i81t6XaFUPsdFvwP1hOZxtkQ1Kd1kPZf99SjRqqUSQoT5a1drdDnXzM
	uaxuZJvm9Lx0wKanv5HlsZWMPwZnlxAufnCI7MIMPKOwXsBptMYsQlWFw/A==
X-Gm-Gg: AZFdTZehudgd4Yvh4RP0lPtNKJ07VcV7/dqZds+nB7TH1ye4hn7XUlKEBqokYHZ1rPr
	SBQbLjdR17fWvj+dBBLhSdlpQyVuJu+TGKUtMPjY5uYlPTAO0vI73FpoIOy5I26SHb8PWFeSPY6
	dJD4LHQ5/T2Jb+cPrtniVqmS3eWSd2QyBMA0F/rGXjJUUK3446s0I1dxWGZhGIAu3rumjUKeeLm
	rAMpxSb2GuEV5hnEZDFDFpeIQg5QY0UN5BAOGT6yS03wcSkbtqOcO3RxKTbUHyTGqmW1YNeASfz
	2RyV37Nv8xwbolfAQv2zOpSBZfqU6EYAS8qTqJZTgJEbMNJTSdSTxw4wExxEl4gDR5I3MBrdyV2
	urft/Co/rBqfuDzmU4tnt0NqeWuznARYfmXXOul277cA9J2itOJ6/grYYYtL6yFIjyyLlQqvxLK
	CWWwwZk/kt8VVJWImwdyrcKFDaKEAxGgBG6Qys3jl1Fvc=
X-Received: by 2002:a5d:5888:0:b0:4cd:ce7d:f3c with SMTP id ffacd0b85a97d-4d1e8dbcc7bmr25741700f8f.9.1796722402965;
        Tue, 08 Dec 2026 01:33:22 -0800 (PST)
X-Received: by 2002:a5d:5888:0:b0:4cd:ce7d:f3c with SMTP id ffacd0b85a97d-4d1e8dbcc7bmr25741665f8f.9.1796722402576;
        Tue, 08 Dec 2026 01:33:22 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d76sm28740944f8f.23.2026.12.08.01.33.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:33:21 -0800 (PST)
Message-ID: <0a590691-3437-475d-99aa-205705f81370@redhat.com>
Date: Tue, 8 Dec 2026 10:33:20 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v7 0/4] bnxt_en: Make RING FREE more robust
To: michael.chan@broadcom.com, pavan.chebbi@broadcom.com,
 selvin.xavier@broadcom.com
References: <20261202185628.847699-1-joe@dama.to>
 <axImmkblZClXc2pc@devvm20253.cco0.facebook.com>
Content-Language: en-US
Cc: netdev@vger.kernel.org, Joe Damato <joe@dama.to>, kuba@kernel.org,
 kalesh-anakkur.purayil@broadcom.com, edumazet@google.com,
 andrew+netdev@lunn.ch, horms@kernel.org, linux-kernel@vger.kernel.org,
 davem@davemloft.net
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <axImmkblZClXc2pc@devvm20253.cco0.facebook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 03:34, Joe Damato wrote:
> On Wed, Dec 02, 2026 at 10:56:21AM -0800, Joe Damato wrote:
>> Greetings:
>>
>> On two production systems, I saw the following dmesg pattern:
>>
>>    NETDEV WATCHDOG: transmit queue 0 timed out 6073 ms
>>    Resp cmpl intr err msg: 0x51                  x20
>>    hwrm_ring_free type 1 failed                  x12
>>    hwrm_ring_free type 2 failed                  x8
>>    AMD-Vi: IO_PAGE_FAULT  x3
>>
>> Since v6, I searched our fleet logs and found the same pattern, a TX
>> timeout followed by RING_FREE failures, on two more hosts.
> 
> Aright, I think I replied to everything Sashiko had to say. IMHO it
> suggested some changes that are good for followups in net-next.
> 
> I suppose Broadcom can decide how to proceed here after reviewing Sashiko's
> complaints?
> 
> Making the free path more robust turned out to be much trickier than I
> originally thought it would be.
> 
> I think if this series is not acceptable, I will probably abandon this work
> and move on to other things, so I don't expect to spin a v8 on this one.
> 
> I totally understand if this is not acceptable as-is or has bigger picture
> issues (e.g. do we really wanna disable DMA if the FW misbehaves and make the
> device unusable unless it is rebound ?).
> 
> In that case though I'll prob move on to other stuff and keep my fingers
> crossed that the FW can be improved instead. Either way lmk.

@Pavan, @Michael: can you please TAL here?

FYI my take is this could be net-next material.

/P
