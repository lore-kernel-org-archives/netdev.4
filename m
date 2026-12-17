Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519557;
	b=k4kqS45kqmo9Y7SVABTxbItiYy+bAIkrzXQTEDC1kUw9wYJfOa1j3xyVQcLMSBYMnNDE
	 V5AG7/s+ffEbMaCm5wBs4ATtJ7/ScvTJHLSCLxAodtGcfwdf2WYbgV8BJHxEH8MA/pTon
	 c+rdjWOB2zOjTWdkCWvdBIzJUd9NlfxjHVdKWzuXOyChFYRZskX4zz1hagbCd9b1s+nCJ
	 W3JL0vDFkHni3ug3vHrV7LOHMFLgI8Own7f0+qj7nbOnCU0nHeuJaAsGz4NTy0R/hTaoD
	 wlXgp8MF5gSmbw9dBQyz915AgGvkF/wrKR2+jQ15ob15P1eV2HVuyyRdIFcUIOuKR/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uxAxASt/86afaUajtwnv5LpsQDVT3uzhwBRFBoVNoXo=;
	b=Dn86kq90Gmy3E255HDaM0nf08rNytE/3uF9e5QQrsTArUO66M9hAkdtCDoaA0gZJA7WP
	 wl5mwCvYPqbUpztaqlcIvEke7jxu+zk/VuPaf0IJG8ma4j1yfkjDJ9an+irsXv/0jiLRK
	 VuzuZl24S4BauqmjkPbLGalTmTBOIMfB2neZmA0BzKD0jN720OXjt3L3ySI9oZx4RO85j
	 q1HEFf542W7nkq0v3y5twxrBF4YRRvwdmZov1U83zi+xdH61PlffowFCRPd48TYEiT8YY
	 weV9/z1IYvH0ukacRS8o+LJ92X15UMuNYp3ADS5umJQiLT01Ibs9QC3VYKOGgM9NQZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=VJbH+dvL;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E391606A336
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:59:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E391606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=VJbH+dvL
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso497897f8f.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 06:59:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797519555; x=1798124355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uxAxASt/86afaUajtwnv5LpsQDVT3uzhwBRFBoVNoXo=;
        b=VJbH+dvLV7dLTnoV6aU3+Dloi5NjDyzFevDISMC+GHOcfR5iVa1jOBGqXTa/paJfB5
         iNlLykTGQXH9Ug8QvFSeG0zTW9M7Xx9GHfuc10bdXJ5p4ZMA9j1qV2mphPDNSXvrxFPf
         Cm3DjbHk2ZVOXoDwQBBut0N0p+J/97J4j73W2DGjE2vhHP2TYIMHCm33UMiyPrmcaK8G
         71PEN4pcCPmmzz+6TPqi+6jtg82PvFhH5DZ5ysQZLZgoepxd0vy4J9Nbss+Bnd+srE02
         j4P+kT/vJGl5jThCS2/CQOldZ0eCMRGNFY+S7sdO4xsmefHHMDpXYNVeGAWRu37cGAEi
         GUEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519555; x=1798124355;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uxAxASt/86afaUajtwnv5LpsQDVT3uzhwBRFBoVNoXo=;
        b=SLfBUkTuUF+gppA++qPupQmaO7fGbCw4RolT3q7Fj1JYS+7RijkMGhCa2uYLFbWPHo
         uBTtvko72IN1MovZ0ty6kpix1a+Pja0pwDfDFxllJufprmxyqZWUGMoZkulmIwPHXZw2
         CV0DWwY691m6pdOsWo8+oRkqpZThoHEv044vUdZVkERk2vJenWId2+a0wTP589bIYVtG
         GKvkz3fdcmmFV4iGYmJyBXsd69wqox0xwzsqiK5v90PlsCKg0wC+QLXRsqb7eHkWp64s
         rbAQLLGl41f+HtMUmiPKUNE52n9kRcLgMUrJyRfVch7jZm5Gt95k/CpoKltYFiejc6ta
         4AfQ==
X-Forwarded-Encrypted: i=1; AL+hErFVT/jBexKEr9k4m+myaU2OeH1DV9DACaCxjMoANqmp6O6cF+dhBg4tGdgpPHt1MtHYH6CWluQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+t23b4LIREMJbaKVOhEg3jAZ3KyTnDDS26WSEPv+DGoLanwz2
	fmaeBpQuvUiVSk1jqcBmIxjR2fOtNUudZsRTsl2P19tyoTqgFk6T4WfL+wg8JJyIQe0=
X-Gm-Gg: AZFdTZfRacHHSq36to7++Qfgp68+oopEKhDfs1wDNNALEpCV8FSLU451bqS6Fs6lPrd
	xtgVZMV4A48TiAot3FROZ5YJJJVo5Tw1RQw+W0W/PecAyxvHoOD2wQL+uDkkzYNu82q25LhbdTd
	vBvyS8RnwfhH17GSKeBzk8HJ8OXxwHZZgptM/4fBuKuOu40emN2E3dJyYd0rf2VKxFErgQgW+GF
	3116G8vFnTWMXaF92v+4dqgQfPkahp8nX6JBlXSo1Eug2pkgf6Kk4y7P+rcPGmDxdLm2J3LQzeC
	4ofu6AxxmqaE+QtYlXD6KKexewSNYqrpxLT74AqDgz1KvwH+Fu8/zqxWXt0/81uhFJOWmR/wFkU
	ltJKCfa6C3u1Dd1EJyXouc4a2YG7RaSGa3yz3MPKbIa2HGle4mJ/d4b11fhcIBZhIolkG+HgTCT
	WtPxDcImwvBmJJz+pzN3ZbU+aFQg1LOm4gBfTmIhEunpzFken8W5rKH1vHrP+Vwj+pkUJDpFVcf
	iQ+IWYk5THm49eFBOAiPt/spg3CvIpcQMiVx4nIpqTScAbm0HBksEM/RkGzt+Re57jeO/7HF2iA
	3HdOIe4WskPWmO9bOIVAQjYG3GebZ89zLod31s1VSDLj/Tvql5LKG9JO1C/609gri/QhbdIKJbu
	RW2Kx
X-Received: by 2002:a05:6000:1ac5:b0:4e4:b28e:f16e with SMTP id ffacd0b85a97d-4ec1d6a63cfmr4185227f8f.43.1797519555612;
        Thu, 17 Dec 2026 06:59:15 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e616sm14898012f8f.14.2026.12.17.06.59.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 06:59:15 -0800 (PST)
Message-ID: <32021572-b4bb-4995-aed1-14f2cec7386f@blackwall.org>
Date: Thu, 17 Dec 2026 16:59:13 +0200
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
Subject: Re: [PATCH bpf-next v3 05/12] net: support XDP multi links
Content-Language: en-US, bg
To: bot+bpf-ci@kernel.org, bpf@vger.kernel.org
Cc: ast@kernel.org, daniel@iogearbox.net, kuba@kernel.org, hawk@kernel.org,
 sdf@fomichev.me, memxor@gmail.com, mykolal@meta.com, willemb@google.com,
 pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 andrii@kernel.org, martin.lau@kernel.org, eddyz87@gmail.com,
 yonghong.song@linux.dev, mason@kernel.org, ihor.solodrai@linux.dev
References: <20261217134102.1002987-6-razor@blackwall.org>
 <9552ebe7dfb03f4cecc93061e46d058dc2f5b7847dd627a5c90bd7e79d5a3b06@mail.kernel.org>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <9552ebe7dfb03f4cecc93061e46d058dc2f5b7847dd627a5c90bd7e79d5a3b06@mail.kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 16:32, bot+bpf-ci@kernel.org wrote:
>> net: support XDP multi links
> 
> TL;DR: In generic (SKB) mode the XDP multi-link wrapper is always marked
> single-buffer, so attaching may fail with -EBUSY on tcp-data-split devices,
> and header split may be refused, even with frags-capable programs. Behaviour
> question.
> 

By design and documented. Generic members may differ in fragment
support so the wrapper is single buffer and packets are linearized
for all of them. That rules out tcp header-data split while a generic
chain is attached, as xdp-multi.rst (patch 12) states. The legacy
program regains fragment support when it is reinstalled.
