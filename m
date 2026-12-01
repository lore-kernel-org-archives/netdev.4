Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126504;
	b=Q+WduKTg5LHt69LKnQZsZGRyjAAutoHcftXXBvuqeEhUc0XcHTaLuG4TVQvykegQwNqF
	 Y2j7TOI6+hQqhLR+QyzE2U244SmJuoIkW6OKNQ0+ilXI7Cm65nXtvu6+cgVljNjiw8obA
	 lVPwNddm6vhEmdfPfltZzz7lCXRvpHDsgCo8ahso6DI/SmgQ0iBw2aeZeErDj3pHGBUub
	 S8Y/jYZXv7nTUfxTLq5TEQd9/2xxYcw5zH57ae0eTbSZu3h6VCij+I4cy2y6MFFwP+Xiy
	 Bh2AHAxJ3H4k5vH14berGsMm1BPvqnb7IDnd8oNFtVv/YQ5h38+6/KHd+G6KWfSbWJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126504;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VS/ymPXSuIJAPojinou5VnzlHLXDiJJxvIUee5lh+ZM=;
	b=OuZhIthijuct3Vkx0Ge3fSyJvtmvkJ3xCS6TtY+AFBQkr10iQjw7nSVVWzAkou8qX7W9
	 iffhLC/P9jghxYD4qIm7O8+tMe2COzQ8/FwW1n5/4+7bz57/SaGaTq7riL3NcSfGu8sX7
	 42ByDpXAsHYy1zyIuO3rAG5EZLgIfskTmFI+oUA+Nn53QWar7gsAiB7cz1JTidEnshVDX
	 NwD+7sl/x1p8VYUJW3bx6eaeHhyBLY42CV4FY3ue5mF5UbAsva1lt6wsb0Bwobmc5IMrx
	 pzK9K/px9GK/wpApHNJJXgMFl3IhJAkZpm2369MZHVv3yS+D9k0P+T6pl5W3Mwdq0fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ajXfSU2L;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WJdOZIcJ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E9CC606A331
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 12:01:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E9CC606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ajXfSU2L;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WJdOZIcJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796126502;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VS/ymPXSuIJAPojinou5VnzlHLXDiJJxvIUee5lh+ZM=;
	b=ajXfSU2L9kqY839nht9+U73d56/NLvFYM1P547DOx/ef7wxR+l559v+e7i6aEtQ2a4dkEg
	EOfDvJBhyUUSXlHTMBk9EOx7/WgAUJsAW5xlZTTZQtE0II+06TktWx9jrcpHll1oYmfqI+
	6JbNrQEmXB6xRM9xUWX5FFxy4Zdysro=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-320-TT9arJ3eNpOHnJgw2eoKFw-1; Tue, 1 Dec 2026 12:01:40 +0000
X-MC-Unique: TT9arJ3eNpOHnJgw2eoKFw-1
X-Mimecast-MFC-AGG-ID: TT9arJ3eNpOHnJgw2eoKFw_1796126499
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48e011829easo7056130f8f.3
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 04:01:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796126499; x=1796731299; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VS/ymPXSuIJAPojinou5VnzlHLXDiJJxvIUee5lh+ZM=;
        b=WJdOZIcJrCkNZskDH/Q5FIYNPOpLfKAEouwRgc5tpXlQjWMsZy4h4sDtLhctQZ9dWz
         zcEL8gRhabORU5cvskCdj2v9lQum1CfAPfF8ZJmMROb++OOdjxii9XpmqI0FLW8m5z37
         AiWySn1q+aWCvEBUZpoubtTc+hE2KIaU4F4mNRFWgQmcUcvI7gqJmvEhhm6aTZDqZHgZ
         2keoQ5898dVM2UcCMr3fJienYsv+gGhBLVoeXE5LQMAL+B4IDZ71s3b2+swXjDGNdhpv
         faC3zvksLHZGjS1K+AjhnunzbZTNNNl0ZcFYfH12csQaRkTakg94XenmsLg1Xft/nMKT
         sMSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126499; x=1796731299;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VS/ymPXSuIJAPojinou5VnzlHLXDiJJxvIUee5lh+ZM=;
        b=kzAYU3CvSL+fHyMLTPx/nrD1Tw4I/361V9Ge1TkJoA+yt43zGRavDaxORjErQfxnJf
         +cUDS+RErA2i6wVg1VWCxCXT/cT5AFu7VOcSMkYhQNUERsFY24rEzoRvAORCNRUExCu/
         5Lx+3Yv13qC9M7vWhvFyrWPcKOOobdYKL4AWjRZNich4JnRNvAmma56GAC8Sy/MWYmqT
         Oi/cbyejJrj/K77oksf9yTD6RKEkm5++bBnTUowZtKZkqXFoaptkw6TCFdlusrKCLkJ+
         Pv5pm+6PM7gGmJ5A1AUdM9CgJb73ozCJ7OsbwtFm0gA8hh8OujTsHl8nfNXFQw4SA021
         nv/w==
X-Gm-Message-State: APuU4Z+u9k7vjbn54gR110G3L0LPPHwlRCZ72i/08TU8JVvlU8RhZ0Gr
	QL+QvzWnEQYml0jfp2ZmuJRA2DAY33g2vs09B7uNQk6my20xweWiYhuhUK8MtKauUe3fhnCfSIC
	Ozr6QTPhk+K+2mDU+mldYFN0RVLOdR0fVOb4VZXYZXX/fXyYuDl14bx5obA==
X-Gm-Gg: AZFdTZekhhep8u5LMxbMUTt+CtsD5CJEY63CsoS1qzhCKce2OC9/oEkUM4MpeKUcJRs
	r6vcE23p8osN5zNCGfi0bvx+l3TVJ+BI0bz+1NFOH4aYahDcGPKeXD+Up1tJ5JcCGL405sAYjxs
	7Wr8ZBXTEVzK8sz3N7U2+Gm4+AZoosIH5OqQf5Xon10O/mBXfvPq1eKJD2iE9gsiuDuFXec+8Oq
	k7yShXQvwmUKs8lZQ1dOmjeyuvD2BRoZMaNcgxKSzr+pSCFeKL+q+p4hZi3ipvqTUNBDGAHbG8O
	g5I+nEo+BdnOcaY07OAo96MphYRHzkHbWU2ebrAWdyfC4UwYyC/S9h8P7sU7+vrTXLgcf/NmomT
	6zTE1ZaVj2U80uWPMHNFD1kHHbA3iQs9XE63Q24Rq3bDyM4kVhNoMi5YdRrejvn84P0DkZomSEl
	YfeYRm0f8qdTp4aZiq0ft79k8R66lr3GDIT/jo9bNxAUE=
X-Received: by 2002:a05:6000:4008:b0:4b6:8c1:bc3d with SMTP id ffacd0b85a97d-4b608c1bc69mr46536674f8f.57.1796126499417;
        Tue, 01 Dec 2026 04:01:39 -0800 (PST)
X-Received: by 2002:a05:6000:4008:b0:4b6:8c1:bc3d with SMTP id ffacd0b85a97d-4b608c1bc69mr46536618f8f.57.1796126498883;
        Tue, 01 Dec 2026 04:01:38 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3c4dsm59409012f8f.46.2026.12.01.04.01.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:01:38 -0800 (PST)
Message-ID: <74d56fd2-9fd0-42d0-b3b2-b60164787e2e@redhat.com>
Date: Tue, 1 Dec 2026 13:01:37 +0100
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
Subject: Re: [PATCH] net: cxgb3: complete the cleanup operations on error
 paths
To: willemb@google.com, b.lane130@outlook.com, bharat@chelsio.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org
Cc: netdev@vger.kernel.org
References: <BN8PR06MB6177F1B73B4D37AC2315B428A4462@BN8PR06MB6177.namprd06.prod.outlook.com>
 <willemb.9699de25f430@google.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <willemb.9699de25f430@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/29/26 15:47, willemb@google.com wrote:
> b.lane130@ wrote:
>> From: Bruce Lane <b.lane130@outlook.com>
> 
>> If sysfs_create_group() fails, the error path lacks some
>> cleanup operations to release sources. Add corresponding
>> cleanup functions under out_close_led label.
> 
>> Signed-off-by: Bruce Lane <b.lane130@outlook.com>
> 
> Please specify the target tree ([PATCH net] or [PATCH net-next], with a Fixes tag if targeting net), answer the sinfo query on how this was discovered and tested, and address the Sashiko High finding regarding the init_one() teardown ordering after register_netdev().
This is IMHO net-next material. A `fix` tag can still apply.

/P
