Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797780893;
	b=tfyxZnkw030V+EMWulNqj6S0oK1t84WzWR3ymkRqFis6AkhfxbuBSzq7GnaVNG5g8zCs
	 ZI0od17C/qOTqEi9olnN79dI5lFyvtvhS7Nh1wE5DLF6I3lKRYaAhHUbdQ+8cRbtuTohn
	 w/NZ5aDF9h5sewDxI5kXsmc1nqYehGeHhO4AnHl9yKHRidMvgmq3xVAxilV3vqrid+OcU
	 vattRPufb3vw28OsVhK8faqzaj/R+rv/sIYgj924OrBbHAoqZQGvTkTExccs+IZBn7xup
	 flFfOwValwybncJZlb+LpI8ZhYFroFkgTZDEbAG3Qp6w8lKgpZgCPEWy3fsQHmvzgDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=0GHHhwBWX6d2SPdLAKexmeUBxElpovAWHqBE9Q5LFtE=;
	b=vWRKRY7zeVFM0YsOZNNIp4+Gh6HMij77FXNc60SdvRDY2cOw5h2DdHuIwIfOBKAhkiNg
	 HKACa35zj90DplAzAkd77ElIg9ZogBXHhzURGFDSTsGNFk4tg+/JfWrDj2Z4t6jEK+cyc
	 VapRP3+wivFIMM+kOVoywg4t5NNgT0I7Xy7iCEOiEZegFn4i/C45qqbMwuKuD9wmYoREK
	 s5D+FXOe8S+MZM0ahjBoMK4za4oqXc+MXpwpsXCjpHN98RuhRax0v3SSRAQHUr4WNgmUf
	 j1y/jI1lpUR6I60qEaAPei+BF7Uz4MHfVsxH0qzXo4I6VjGGjg4EoXKjsryDbAhywsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMwoV6LF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F259606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 15:34:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F259606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMwoV6LF
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-681d7999c8aso791301d50.2
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 07:34:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797780892; cv=none;
        d=google.com; s=arc-20260327;
        b=g32RsdvpAZA0ofSpuIZDyHO5XLu0fGWMtUzBkgHsLUvmHGXnL4LDLY4GzOFdqL0UOk
         3Tw1koG2Xp/DR5DNjnoIos0IDCSH0A+vN9mcf4dP57g0fbDLxvXT2R9wyIROiSBwaJoK
         LjxXhzQnDibg+UVn4wuD+P0b5+adqEIlunKibrrcv1lVGbfco+t31YkwmQX6OuT5Wuqs
         npqYrxj8xe+UAlgFKe0JI1OnXOeJHQmbmgXjb3iQR7r3f/+eXBlt+jIhJ4SrdIUshafx
         c3kxUrMD6GJeTHYPLWVbn4/Im1PrUbmPfd43x/UV395IAwXfYfXSngurkmmefIvIVg3W
         8Z7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=0GHHhwBWX6d2SPdLAKexmeUBxElpovAWHqBE9Q5LFtE=;
        fh=g90VHja8WB0WfhDZJrkribaDofRu7N34ueen269Pwco=;
        b=adjwczVqHOAKS/PhAv3tXePLAwipwxWIoAJlg27lWrD7vUWU1y3VRVthDFTNKn2qzD
         meh0Tqo1jJC4zjYrOkWHFCNMJFQ8Y60SR/V2vai8U0h9vKV3ExLILAQAqM1cf2ROfVVr
         RuaWqRIw1L7QXSGqRsp5gyCgCCCtGYu2GwSMYiXiC3Y8TNICEp+CJmn6hh90oMTC2FMu
         HkPBszDXjOmfnR4Bw61XTYWpwaqTh8tKba4c8hAK2YLJKD99Mbn185maOcAOpVHyTclQ
         ChsVhJf3+uHHcMOX8tbi/94NmIPemoiC+KtOPV60WZlXP50bfvRQ1CnAfphVMIEEHJor
         uS4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797780892; x=1798385692; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0GHHhwBWX6d2SPdLAKexmeUBxElpovAWHqBE9Q5LFtE=;
        b=VMwoV6LFomrEfU4N0LxEfL7z+O7gIFJ/zkEyubu2XXSNUoE804LXXV3IDfRx1MXjl4
         ld0cKGphLPC7fIJD46WxrtaMbGGnmKkXVxcVEBc2iNfat6iFVkaKTquiG+c0+ORc5i+x
         PsA34uXvV2rkXg2ED4wMLe0GRMzFh4brSN2QX+B8Ig04jTb8Cek+iOGl0dr88xxlKzne
         3woPj3eUazcFl41jt1C/ez0v9HKTDvixDav/Dp953DQsf7n2Qp73EyT3ZXILp1owgEYP
         UFuxxMcJGNzpTdzGmZXQXQPCzftHh2SEj6ztnuvscLULLs7cAlrteZKTegC/wZDum7dn
         vnlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797780892; x=1798385692;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0GHHhwBWX6d2SPdLAKexmeUBxElpovAWHqBE9Q5LFtE=;
        b=ghCYMOhMl72PJvw1SnqLkNwJVlKKHlwNzgACMMbkrQCH1o4AmPLtKpq0qRV97wYjXw
         HC3NuOTDWTkLpvA4klWM3eH0CTphb8XG5yUi1O1mcBTXynRVyw3VqGiS0dUlRlSbqKQ2
         s/u+ENJkPw1iWtWfIcu0DMzy5Z6M4YnD1YIpCaOm7xSznVsE/+SQI6DoSORji0682C8S
         hhBRQffB1Ft1MY/VImnNzj704N/UcfHccrZ86CPUEkSUuRx8hXpI8dFCYPMFHG9u8B/w
         iOOHWaZNslIQCORgH3fctxnI7Pxi9Ge/jSSQ32s1G8L8ad+3BgWhos0ApGcmNGXNFXdW
         vlbQ==
X-Forwarded-Encrypted: i=1; AL+hErHzpV7xa4Er0V5vckXL/U+drh5/eF+But9j3giKVt7VUPLa1vEW5P19MMJl3LeyyZo2pwlv3bw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0gq2ZAQ8crdx339XQKsJBOOeMNiRGno+Gm84ui7qLWaZmbeLA
	jpZCejdQVdPw9n+XsGwVUnYZ9VpcP9msaRbiB+m5C0olUi2qrqJYHgl+jdcE3GB6NmZlGclJ1Mh
	H5Ux9EZ1A99ItxnOdeGt0XEW4SocJ7Ks=
X-Gm-Gg: AZFdTZcsGaeR3s5HBLIlYPMEEXo9Ftsw4ZywEYW2zppIlNOL2zwFVce9F0VaZ3dsrhc
	b7kAmBy1MczFcjmNrlKgfXF4hQOLzBljM7oLew59P/WgFUfNGpVJdxPe4ydQa8DdSIZAfDPByau
	gaHlkKLhrgf/eFn9mrBNBpj24oYq+2sTg/XgHCy8aIK+9HnZe0g8ATrPiG2DOCMOQeIv9KXLT7+
	xnoqnGFctEBY2F+NzsJzku4uqhEAPddeCZT6Ft/wpS+ndaYh0FaJaDSPuFYzrbjqwrRfqer2q2u
	6e+r7LtD5MegJkUm37LIuNYIFTk3aMenbkejAC1yXJGGGHA542u5z3KZUGs2B96aDEQUg5CD438
	WYgLZJXf3zGJD5chv3NHHqS51quI8OZlUnUsf7YlmwH6J5v/JCezsPM0aXlkr8kFJl80nhfyyK/
	Yhm+jLxdHVISyG7nU=
X-Received: by 2002:a05:690e:13ca:b0:67c:295b:a0a2 with SMTP id
 956f58d0204a3-681da7f738dmr1142861d50.127.1797780892174; Sun, 20 Dec 2026
 07:34:52 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 07:34:51 -0800
In-Reply-To: <179778017155.3147.5957663301266957449@kernel.org>
References: <20261217202748.8783-1-devnakx@gmail.com> <179778017155.3147.5957663301266957449@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Beyonme Devnak <devnakx@gmail.com>
Date: Sun, 20 Dec 2026 07:34:51 -0800
X-Gm-Features: Aa3M54qV2tKEtbDbLcBGluYr-TY-xGLiXUlBYGRyDqPlFS-FlfFac_L3oSit8K4
Message-ID: <CAAkBwc1zeQbW53jF_cUqaarWqNnrzJGLCYD+A2jk4bYC9ihJXw@mail.gmail.com>
Subject: Re: [PATCH net] net/sched: sch_cake: initialize cobalt rec_inv_sqrt
 in cobalt_vars_init()
To: netdev-bot+sashiko@kernel.org, devnakx@gmail.com, toke@toke.dk, 
	jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Good catch! The issue is legitimate: when a flow bucket is fresh
(drop_next == 0) or has been idle for longer than p->interval
(drop_next in the past) and the arriving packet is already over target,
schedule remains > 0 after the !vars->dropping branch sets
vars->drop_next, causing the activity timeout tail to overwrite
vars->drop_next back to now.

I will send a v2 that also recomputes schedule after updating
vars->drop_next in the !vars->dropping branch of cobalt_should_drop(),
and includes the runtime discovery/verification details in the commit
message.

pw-bot: cr
