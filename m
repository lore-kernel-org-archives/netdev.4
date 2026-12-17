Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510323;
	b=BM5hy2ziTTUuQmPSptZ/Iwrbm7XENNIrio78ekctvpfmnJS9uLAIMfpLLwIVlJMFM7Xd
	 cbCOS3cBEavHU4mZCFsDX6K3MNy5mlCsd4QPSK66gw4EPpv67e4oTF6RqoAHZX9A3Id17
	 TA68Qx77wq2hztE9CCF67spuZLiq6KimFQZVmJHSxiIU+UGLViviQeGxgx/0gulNHd8Cw
	 nNbSW5IQoK+4QaoVZCl+rwMrZp1jEAGPOBRY+CLbq2hJkXSEKSesCfa6M2ZlDaKks3gmS
	 6Xi6iSj3i/vd7rIMZLol0swPllkXzmRuWLsXl79s2tImKk/zdMQ542GD8g8Lj0uYArA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510323;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FoHg5ovchoqF5aEXfWtPhJIeQ+cmzXfVALmLHjUS52Y=;
	b=3WGXE+icfy0pTG1mujMaE41ru8O1p/Wex+OorvxQe86oxs+KOFF5FIlMRhS5dl59Qy81
	 PThW8lnqbe1g8yMUgDdJ9+uOkyCAruIpaYQWq4EMZ00wFewCylgiQvAaaSIUzszEjokCv
	 Q5343rcxpbWr8chG9tKwLmw7tHShzoKo2mSF0AYC3Zk98B40sLYmXUc/e9ZlWlb+Hd8Sj
	 KHsmlFIKrjdGNL2RqVvYd4xTOgblR6TTM4sO5HEoGr0BOf0KE5cyb7tcLo296uQY0LcF9
	 YNPZx8HRe5nbhr7aV90UDcQsUYb6y0bUAN1Ps2weL8tmTdbPU5n7pMUPCZvNE0Qbc7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="DJCk5s/D";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XPFjUjG7;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B64606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 12:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9B64606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DJCk5s/D;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XPFjUjG7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797510321;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FoHg5ovchoqF5aEXfWtPhJIeQ+cmzXfVALmLHjUS52Y=;
	b=DJCk5s/DcvBMcBW76/a65ee9ckYBsMLe0mVbs5T8+TIV/1pWaAeHKRehnjfH9Zr3nO441X
	DUQmSBnghaTH7JShwfS5POw4Litm4FfBiwExlluDjvejI2Ju1dEUNByxSu6AvkOwMTiwqv
	TpEXHu6MxAxQ9TD9508b+VFkyU0aYtE=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-655-sC1E5MhXP-SwaQ46Zc04nA-1; Thu, 17 Dec 2026 12:25:19 +0000
X-MC-Unique: sC1E5MhXP-SwaQ46Zc04nA-1
X-Mimecast-MFC-AGG-ID: sC1E5MhXP-SwaQ46Zc04nA_1797510318
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bd7eb04b46so5277895e9.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 04:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797510318; x=1798115118; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FoHg5ovchoqF5aEXfWtPhJIeQ+cmzXfVALmLHjUS52Y=;
        b=XPFjUjG7tKwydD/tjL7F5t6aD7xpw+ooZk9pqEQE4b/MC1W54pbGBLfYv/dhI9/y48
         5OVL6f/qx5ixzUvGmX1vseOAoWlcojb8Fy1E1VSqrkzxkxb+jSkNcDC0GP83D2q6Ew7D
         tdJf4DKxIT77CL7J7w0apiHRxaV77oTyBciR/6M0HsFbV22HtOTOKdvzrWmWP+ZOkjbW
         On/hKLm4LJAydEYkNccvJY9q428b6VxnTPcmgkhoB0EQpkKkJqHgC3XQz1bovjyOLfDL
         voU83zpe4yr5u2rAa6BHTBLV3atl3xpL/skN1v9oKyIdM4woA3WwaAEtlNSKBmKSSVSk
         J5EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510318; x=1798115118;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FoHg5ovchoqF5aEXfWtPhJIeQ+cmzXfVALmLHjUS52Y=;
        b=mc5Zhk9b2/yROMUbtT4e6jwa/hnnT77gVn6PPdWwEM7fUnCXw4tFO72qmOsvH1j3gx
         SsF/6SJJnzjnKkTlweYXUuX+jS60Fd2tKLjh/kaORJi4dJh8ZJCVJ6zvDZ8aRtTa80wW
         gS3YwDxrIZDFruKyNl5m3UalXesG8GdUICqgQ07ILHUFtGgUNtIiER8toVsc2PfSAipg
         GxQ7EF0IdwocDCF/0+RDZ1URTBM+JGhhFRWBRXAIzv0n9AGebpXeMJkincSlsJ0/VwvJ
         uuqFGDXuPnV6b+GFYfYx1Xhz+dIWrQOn+zpSDp5jZtWuMSjON/FsZfdfaesV1gB5PBCJ
         zf/A==
X-Forwarded-Encrypted: i=1; AL+hErHA+SU7/RMBJmax9E2KFK8LMhjsQ1pd9xwqdNgeq7pp11nclRWJR3j+UfJ0vdS1Kip30prYLM0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEANIC9W799KwvUn62o2RaryJastCWYLMN/Axtk2Y+9ik9fzvg9
	jBxypaWqlmj/qMuMSJzB7n7xWJSuGy+zp+R1YcqfobTvVsR4LAdKW9a9Avl8yijgOR05Kte176j
	74vuCzp7GXIskdMj61AIc0H0TgDDvr1XWPnEpmYCycnER/Xhx1g4Pdac2uA==
X-Gm-Gg: AZFdTZcqHm6oV3ogyyyUfFBhESBs0HJ4noRKsJ99S9jBYG+gAJc23X9CjMuVVmL44P3
	a6+qDZtm9CHQ2J4eqFSI7q22p+jT5Es8DxCDFrtbZ31yTdOxyc3P1IDwb+2LY7bJL7gf2AXTpn0
	DiVlx//kiINmH6IZuuSg5IACH6aV5iAfusPR0pDyXx6QZkWEdUULtKzKk1//VUgD1K0Oxx3lwQg
	gSTwTYeqOcaO6PUkJYHD7KRz/8IogN5urwvlQLPoPDqX5PE8V94EHwT164dyJmVC7+5P5sbMP1c
	560x8Go7tXc4zjX66IY1luHRGkGg7osbGCNge2C9Aw/AUjQUKVVa851uBYX5Eepls1nxBftjN89
	9v8rZ142CNiFjJovNaJrZOgq1s6L1/MG/xE+lF0hrUkL4hyLZR4m+s3H86OywV5sPAc2jFZ99k/
	cyfSWcw8bRJa2BMMJzh1vgZ/O6oaDycTENuomAt23Tw/u6QC66frB6EC0=
X-Received: by 2002:a05:600c:a04:b0:4bd:98d7:bc3e with SMTP id 5b1f17b1804b1-4bd9e0ced26mr32785075e9.24.1797510318410;
        Thu, 17 Dec 2026 04:25:18 -0800 (PST)
X-Received: by 2002:a05:600c:a04:b0:4bd:98d7:bc3e with SMTP id 5b1f17b1804b1-4bd9e0ced26mr32784525e9.24.1797510318032;
        Thu, 17 Dec 2026 04:25:18 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eca70db00bsm1523999f8f.1.2026.12.17.04.25.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 04:25:17 -0800 (PST)
Message-ID: <0fe08209-bc24-49f9-8685-41ee1546abf8@redhat.com>
Date: Thu, 17 Dec 2026 13:25:16 +0100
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
Subject: Re: [PATCH net 1/2] netfilter: ipv6: stop the conntrack fragment
 search at AH
To: netdev-bot+sashiko@kernel.org, pablo@netfilter.org
Cc: netfilter-devel@vger.kernel.org, davem@davemloft.net,
 netdev@vger.kernel.org, kuba@kernel.org, edumazet@kernel.org,
 horms@kernel.org, fw@strlen.de, ja@ssi.bg
References: <20261216015355.3183366-2-pablo@netfilter.org>
 <179747583482.3147.13315542055987519410@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179747583482.3147.13315542055987519410@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/17/26 03:50, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] This patch makes find_prev_fhdr() in
>    net/ipv6/netfilter/nf_conntrack_reasm.c accept only HOP, ROUTING and…
This looks relevant.

/P
