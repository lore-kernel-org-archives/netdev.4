Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656313;
	b=plg8qZpCVsKx0OjWEvidRxAbyDWZIdu9DKoaCovXrHam+RlO1abjcJ9nb4ru73KHC+3j
	 9EGNKj0eywqbY/YsJnGL4Ip7qpqCXsngnpaYKuc/9lzKWFi6WxeKdCE/NDLpWyCbv35bZ
	 wtbZfuCS4fIdFlxaPm6L5qSA0GenN4A3GLMRC3ZPPAIpzU2cec4Oe9OKlylN+BJh2Mdyg
	 WLWc238BuKxw50Hw+OabSZQxMsSS0VN/H0ra/ppi9tZRKSYCmAxcWoD94ACcJ4yhL5Iyr
	 XVXRRtW17SJdXRMnBdq2tF9uIWv04kMKrsN6L2MuB9Xgh9DPW3kxGkN8Pxkrn7UbHtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=sBSie+MJJWXC1EtOV0M0xl4M/vC+78bC+m8x5dl60Iw=;
	b=FdfsUU/Kn8diOKxaq3YqfUU66EH6drXqxf0GyWzgfufoXCET24/wSm/as6OsbDlDuOAp
	 iqGv3Zz8FJ306qf6AZF+2Y6UXthJuv9rjNPkCJ8pfy+i7+pDk4ttPqkaUZNxNL3y7/D2T
	 uxZ37Q/orvfWbRpMmpPKbdcyQ5FUk/S5zHkEwlTNQKADSiVi4JKxToUyLPvZK84e5Gsb2
	 bQdwwuwh6ueoGNEhmhOr5Rh28lSVcci4zlzVRzNsZjSG7hicfdgDJ5GTNXl4LK01sYJNE
	 EsOwxAWWoxZ0F9SP3Hkqwv2sV+HCAWiPINOXR67dJdSs1nHYLYJtBoKpYDFQagHl7DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Abi6QUts;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE06606A331
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 04:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DE06606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Abi6QUts
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f039516555so906002e0c.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797656312; x=1798261112; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sBSie+MJJWXC1EtOV0M0xl4M/vC+78bC+m8x5dl60Iw=;
        b=Abi6QUtsKxDPqXz5ne8QVeNGswMaJJxYslmV7cnpiv9Piz8jzjfQUkvpq+zjHJX0OC
         E6dsWtj75/ajQ7gRngruTU8FH3SXtkE4jgq4HHao99HYb8nagPFZC1Si4ZcOavu3IloX
         o8YlcC2k8l5zwsgpELmoJpX+KakUqlke57KY/vDuxwpe8aw5p4jMaB/DRj4eiWRbiZsp
         KiZn8mSNSKrRvAS2SsxVkamQ1Ctzx069SjjXD7RSMVS+l7y1Eltf7fYIQPik9Pz59gVK
         JGC/TSTY7AvlSXVcB2PjUmd53O7YVr5MuruZ3TKVa1gDfyGc3vl8+3Hk+DvgMYNBKMxn
         85WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797656312; x=1798261112;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sBSie+MJJWXC1EtOV0M0xl4M/vC+78bC+m8x5dl60Iw=;
        b=sJl6CzzGmL8jGWddOZ1c+Zax93lC7tfT1E6mXFA7Zm0nJwPaZntjqug0di/AqO7hDe
         nkudl7VGirhMqiC2DGZsS9gldLlEvnOHfW5beyY+hzZAOvLbtDGwdPvyvR7KUpOaA1VH
         zKiQg1s6wgAuOY8Hz80gSJctN1usVJXQboaAA1Tsxz4pLU0gEGQQf9dVACn7wybTB0YF
         GMv8y6Mzxc0PDX9YaZ8NWdOLRTF9k83NASxGAtv3gwLVMuEAOYJrxJIbj2lHAMAVv/9q
         9ndDsCxeXzwsem/2F3SkcHt4b3k3ABYyeXqYAelr/mfyOPDBcyj5oobi4F3dkuyVoia2
         BmHg==
X-Forwarded-Encrypted: i=1; AL+hErEYw1oamOpQ0wp13dckKjgT95f1l1JyyGpX9A3Kpez6d+BYWw21NlW+tQPDlApj9RGS7591hc0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwKDcsoIlk1PWDnwv7prKz5j2oFFuPm5Qama0NkB1fLT9/KUY6
	16ylPss51w1l5/CP2lo6cogEBhTNhXe2rf4HGXqKV3bGWtemXf07MBAT
X-Gm-Gg: AZFdTZfAG4e87RA1XfbXUjtNauJkynffONLdrz5xWBeI/YPR8roOmdU5+6AefYXihWd
	zmRjw2eP6A3PKtjbpbnABgarPbhxqpNj0Qz+ri/GswV7EJa+h/2fkb/iNiayjtoHl48+Be7M/UN
	MuNA645uRHeNH3LMnr3c2qlE8ly/wbMVPrkzw+7xM0Ue05t2zQzhcst2u5LFr8ju9QripJsBKpe
	G3t4f/bbQBUqSOyD6hc/aOn36uyiCUoRQqOr1Y129uUxyturVaLZnNITmpJL3/MLYENykl5LGn6
	NUQbJraRo8rWjzTOqwOgzfoQoRsSgxmR9YVWAzVYkgpHZDew7xMUPM13GnWe0CIIjGwwbFmgckM
	KkfJx50Nexy8ROYOHBcY2He4BUXSxfFqUcqOB+jP5IAjEiaV6dfofJtQTnIhe4Cw7sgDd2L9Taz
	TRzVYnISYgBKfJRN2wI5eySL24dNCIwRSn+pe01uFeUrI2vWTeqz3KBGMXnfYc2iXZYLlE8iWzk
	CWRKG9jYiqdGQRU2Ez0tIqaQDCWxVt8U8ukFPjpL+jYm60UkFSFzuCbUD9KbGxlEQizH2gUJ2xH
	mSNYaQfW1xby/Suw+n745wckcmqM7jw8+ySUSfX6TS5Vl92yXSSKwHZuPQH/VXzTQRc0JV6Ew0W
	FV8uKD/L2KMoK+omF0WxfN8ZYi90fnmhB2nO0EdnOZvUt9e91OfHrW+M=
X-Received: by 2002:a05:6122:614a:b0:5f0:3994:6311 with SMTP id 71dfb90a1353d-5f1d9f2b5c0mr109414e0c.18.1797656312281;
        Fri, 18 Dec 2026 20:58:32 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50f86sm170737e0c.1.2026.12.18.20.58.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:58:31 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 20:58:29 -0800
Message-Id: <DNOFZ7O5WTF0.3ST3Y93CQHXBP@gmail.com>
Cc: <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
 <pabeni@redhat.com>, <horms@kernel.org>, <willemb@google.com>,
 <ast@kernel.org>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <eddyz87@gmail.com>, <memxor@gmail.com>, <martin.lau@linux.dev>,
 <song@kernel.org>, <yonghong.song@linux.dev>, <jolsa@kernel.org>,
 <emil@etsalapatis.com>, <ihor.solodrai@linux.dev>, <shuah@kernel.org>,
 <posk@google.com>, <dsahern@gmail.com>, <netdev@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf-next 0/3] bpf: lwt: fix IPIP and forwarded tunnel
 GSO in bpf_lwt_push_encap()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Julius Bairaktaris" <julius@bairaktaris.de>, <bpf@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261218184532.1340667-1-julius@bairaktaris.de>
In-Reply-To: <20261218184532.1340667-1-julius@bairaktaris.de>

On Fri Dec 18, 2026 at 10:45 AM PST, Julius Bairaktaris wrote:
> An lwt xmit program that pushes an IPv4 header over a TCP GSO packet
> loses the packet in two cases:
>
> 1/3: the outer protocol IPPROTO_IPIP is refused with -EPROTONOSUPPORT,
> since handle_gso_encap() matches IPPROTO_IP (0) instead.
>
> 2/3: on a forwarded packet that is a GSO IPIP or SIT packet already,
> bpf_lwt_push_ip_encap() moves the inner transport header off the
> innermost TCP header onto the middle IPv4 header, and
> qdisc_pkt_len_segs_init() drops the packet as SKB_DROP_REASON_SKB_BAD_GSO
> when that header's source address is below 80.0.0.0.
>
> 3/3 adds both cases to the lwt_ip_encap selftest. test_progs -t
> lwt_ip_encap under QEMU: on bpf-next/master lwt_ip_encap_ipip/egress and
> lwt_ip_encap_tunnel fail (1448 and 1428 of 5000 bytes received), with 1/3
> only the tunnel case fails, with 1/3 and 2/3 all lwt_ip_encap tests pass.
>
> Both go back to the commit that added GSO support to
> bpf_lwt_push_encap(); as neither case has ever worked, they are sent
> for bpf-next without Fixes: tags. 1/3 was found by the Sashiko review
> of another series of mine, 2/3 while testing GSO of forwarded tunnel
> packets.
>
> I used Claude (Anthropic) to help write these patches.

Unless you tell me how you're using lwt_bpf in production
and actually hit these issues... AI slop is going to be ignored.

pw-bot: cr
