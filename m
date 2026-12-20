Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797786307;
	b=vJcRBNr3a54l4TTuVgzh8AoyEmpgP1FDO9WeCo+3djoU5PyT7gsYC1LJoP1a9lzH12F2
	 gRehY/ZKsqKkHZsYX1n4OG96GiIZwdJugsPBiO2sba5cGtBu36SZgwjeKxoV7kFb+fdO4
	 vBmEKWDOKHmTuaaA+AQhWqFW/aIqfk/xO8xTrTMGK2B5PiRrkT38B3PhtbzY18oLiN79C
	 Y+wl+o5/Wgl2c9aqjCzslSx1jm31hbqJjN3MWiVVS+6fnzRl6HpK+8omds7vRFuW9onRs
	 Wzd4iU6XFcwz52Hlu3jEI1WBKDRoG5iUrD1ALaIFc31ZqC7F1peaE7rWuWyC7dcA6cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=VYFW1839a8MlIhmenvfLzdWlmIwRvA62VDqUOaY0NF8=;
	b=3NGrlDzEw1CAEm3YDH8vD6oXwIIr4r2bKOkRUeu29DqT1t8tdZYq0vRD2viYTdqtwWQ4
	 QXm9Fvc4FOIPvVMQ4eBmQqGt0Asg11O/fw770WxQhP5naQ63GGnRzVU86sc4kkMeZfetV
	 SizEbOZ0RaBBE7Vc+6qqE8GCPu25YuBdnb2znnLW9PmIHYaj/4iNumoTAGWZsnaWof/Fi
	 SvL/ThkzKINHjSIgvW90mxhNIXup6UYc15Efu7zgP4yBEFKWQOXBpKI+JnocHzhG+S0YQ
	 X8dofNu4e1Q10hJHU1HPAypVHQk3PfwjnhGiShv5UWDhQzZAwi4wUcti71j6zNTiFOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=uMWrTNnX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A406606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 17:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A406606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=uMWrTNnX
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8f23e273f34so678415b3a.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 09:05:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797786307; cv=none;
        d=google.com; s=arc-20260327;
        b=EbxeLJ6F7SRZo/68avIqmZqRQKacuqxzzUk7840Tu2Ve9x0C6rsyU0zFrVLNy1w4nQ
         7LjSYV0YTWKTFaztuvF8G221mV0Up9lB0X/MhmRrDxEIIMrUAk6AMFxvDPISNz9gts5G
         k3mzIYU/0fmvPPk+/uNWFqXKrgV7jKvBYmELEmt25PGHPY8gpE7XdGAE8mP46w6IbDE+
         UNwnVLOC3H+CdHJkYY3q/aGfpgPa3knhc7G5ALF9wvoYWOGeBetlUQ37FdRAr3LPJRjW
         cJHdTuvjBx7Q/FaA9zXY3UH4xR357W5C3HG30KfYIjy/lAZRTOVqvx5MIZ79hl81lxJo
         fLHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VYFW1839a8MlIhmenvfLzdWlmIwRvA62VDqUOaY0NF8=;
        fh=mESKaV7el16HYJO66gxiOlP2A5yCsZvpVdRg3XAFavI=;
        b=oZT0+sYeVfqdbu7nsRlyugMFbM67a8ojHvuJYdWlZrJVRib9QjcjZ1Ucxnj8wAWfbO
         Xj+coocTHqbCPcKhOeC/38IpYXFPv/dCqNhDIp4IeOrVthXInTck0EoRhVlwKzHIh16S
         c9vgpunhOdB41n6TgRPfmIvIBLDYwBfIxI8XlX4B9xhgsEf4xgR9PRCRmtKBZCWjLC7K
         l1XnF2Mew1BYYPLmpIlYeSAklhv/2CEhpQgQCY1FSQPKiXqSZDS2aHBOvaNyDn9xxdPl
         MdbGVqDdO0cHVzh0y54wA8VUHOA/oDaj97B9MAtcmDs8bB5PGAa9vm9/NXrqpPhtdJQn
         RCjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797786307; x=1798391107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VYFW1839a8MlIhmenvfLzdWlmIwRvA62VDqUOaY0NF8=;
        b=uMWrTNnXTRJuilqfgECP2r/dStWfWGPeFewvFFJh+sCLB7mO4PpVBfQxU6JMXCnJxk
         sPk3C+btGDi0MfNQJ2FTcFNSib2F4wjMwOPREc4fUs/3nr6k9PfAhpwhwKhMtjEO3hAu
         2BmyLJ8vWUe7xhgSH6uossf58/L1M44N588FY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786307; x=1798391107;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VYFW1839a8MlIhmenvfLzdWlmIwRvA62VDqUOaY0NF8=;
        b=lB31SxUIPqYGkZJu4e9h+17dB1OocdnNTpiUoxARCQi26oxW8grr7h0ednb7X0MgIe
         aW1i/eR6R7xLh2HNItAa4Nr3C5IJQBvPI6R+5++/niuiJK6tUGoSOQFGFYnsWfp62sY2
         FnSN6vT2cyfM8+8QgiDmVyi4C3PLx/fMCAr77/JNb8k3aPXmV52idMrkVQX/A6ltIQqK
         Gq5SJHZqywt43ryODu/GlB7H0MOuJ1tIsBnTZ7RvhhScWbkIAsHgWMnT1cM9TjnYyzOV
         5f7aKySz8E1k3SsKFBg/8c1jlRYYBsED55PAuqQAzbA/hjnBxH0RbW3+/M/imcYw4yHq
         8BAA==
X-Gm-Message-State: AB4q+uFqI1QMH0miHHrlh+o8UGlkIMWC6ulN/b3vijdpz60ydNxeLmXu
	BgfbiRLf9q1+TVYZppNL+bio0rAfbErWsF92LlPIivQVChshQ3wiGtG9z7h2KuLMw2gg91goA4l
	nz63DHDTQptGL5CtwMn6BHwfDcMe6hSLJ/rKQsMKJ
X-Gm-Gg: AZFdTZfl98Hqh7yb7hE+dbfOGRLbt0kIwe1w+D5r24I+xpuhWOG+IpVwv6bTz7Yq+Xr
	0X6Ztao30cxaSJC5S5Bjx3vpDu9KxUjvpdB0K8GePoGbLzD9kZho3tEryjReXrNxm1nu7lSdBHC
	sEsVYHd89VrQTKw1q7dRGoh4Au7YRc5iCcVofBtR6Bwoscp6dFGxXcp/oQsEjoIqulynKuXwJdO
	X7NrGZFrs3iq8i80SWdDWisJ0nIEcdvqzdVrvOpPmIruXM+4KOXDx7Dvso4V2Vzh4FO9kJreqNi
	WI0U2uxWcybqwQTqH3Lz0kzBiztp5PSF7Y4rl0Uk26BJS03uz+nUEaUgtinl314b05FANU88G6u
	wGL2lopLQI+xJEO9+TVJKILOg0iineQB8ZWsMHfAp3MxIC6tlvCWIMudwBvYQ4LAJKHG69pWxjo
	MvQPwIXd1bT0aIDME7IFFXF6zFxPT5fSOrDXQ9FTQAr4quXemxzaC7ji3b/g66Jo4d3+kFoUUsS
	EN2nOGyqNE0tLn6X79pVpvf1mhZ
X-Received: by 2002:a05:6a00:a0c:b0:8e2:3cd6:4243 with SMTP id
 d2e1a72fcca58-8f246d4145dmr3150145b3a.22.1797786306775; Sun, 20 Dec 2026
 09:05:06 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <SER-FAOP.v3.r0.20261216075206@mojatatu.com> <20261220065456.7600b46a@kernel.org>
In-Reply-To: <20261220065456.7600b46a@kernel.org>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Sun, 20 Dec 2026 12:04:54 -0500
X-Gm-Features: Aa3M54qIe0ZCjyJE7v6eeqrTJghzFB7maL2FU-bYgZ7mH8jP0iCZ4bY4utUg8IQ
Message-ID: <CAM0EoMnpTfqGXZqRTASzD+VP7cNor=aQPqPgdLx4+tqHCa-nnw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 0/8] net/sched: do not commit a change that fails
To: Jakub Kicinski <kuba@kernel.org>
Cc: netdev@vger.kernel.org, jiri@resnulli.us, davem@davemloft.net, 
	edumazet@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	shawnq1@163.com, victor@mojatatu.com, ycheng@google.com, ncardwell@google.com, 
	mohitbhasi1998@gmail.com, tahiliani@nitk.edu.in, lesliemonis@gmail.com, 
	vsaicharan1998@gmail.com, sdp.sachin@gmail.com, gautamramk@gmail.com, 
	david.ward@ll.mit.edu, vinicius.gomes@intel.com, vladimir.oltean@nxp.com, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 9:54=E2=80=AFAM Jakub Kicinski <kuba@kernel.org> wr=
ote:
>
> On Wed, 16 Dec 2026 08:31:48 -0500 Jamal Hadi Salim wrote:
> >  8/8 selftests: tc-testing: cover failed changes that must not commit
>
> trivial conflict on this one, please resend just the test

I'm completing the retest now; it will be sent shortly..

cheers,
jamal
