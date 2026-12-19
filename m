Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711779;
	b=XyWv1/LmpHUcanXhzK9LUBL/s6jJ/xmlXQNNjDAosjOa/jU+sPpAUVBiW+DEcsdaMqNA
	 G/i8OkAeW3RIjVCvqQODIxgmgMLRwRYx59yTQOvE/L2UMLelvIQnQ5Ujj7ZGm/WW+Igx4
	 v3jqYXuPaSML6cuoe1YVjS0gbJH+00/4ulZB6nkpczx+u8FyE/5Qvd6mhRzAC24FsXME0
	 KtRLhWPwxE+hd2aNfdnfzvVa8ixoqQqyShjY0t8ZjVrTGzK63XXn1olLqDYkxDADRdrei
	 9xQuBlTJDrQSG7/KxvZ9WoFcW+9gh0UXiNkUEQYCGMJ9TNfikzeUebMjGTCBeh2qYEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=4VP+Y/CBHagLx+UGjbTTwqYzlPKSSPAbEJKKWoC+f6U=;
	b=diAmIm+GZ9WDJ1jNWfdaCAjUjJpsyRsUh8nKJMhV/k3Qq3p8EYxdDFpwzuRu2Rluyzep
	 aPtddcvcjVc1Cgjg9+9tJZZ8r5MOEqWEdY7L5GcLlKWjagQCk4Wbym9VKzpLUlQ3JV2c7
	 AeHvZPEcQy0oqRfKOZASE4Pg/sEQMl5iFwHgZVUsYAXFmD3M+GlZn+UDlhlIo3FewLXy3
	 bmPDCm0BM1jTv7wuKGsdjscD88iWUz5TL6GnbNiUJzwjlkqA9CrfL/dSuv4vWWlK46xBD
	 PEvtYOQHDz21jEGbxgrB/f9lijHUKzZSjOiCumQZbjjs6a0ccSMqDt+1jnT/66gb5cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=jwUYUkUo;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5340606A332
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 20:22:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5340606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=jwUYUkUo
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so3858614a12.2
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 12:22:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797711777; x=1798316577; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4VP+Y/CBHagLx+UGjbTTwqYzlPKSSPAbEJKKWoC+f6U=;
        b=jwUYUkUoVFa9lig6asBHUk5Vq2hQTdnt0p0UjnfEE3IzeFEUnKBw+El4N9ltiRHNHZ
         aF+tXSy87V+ka2lELrdNnvCi9+tsI5ZTv8g9QkUy5Po2E8pXgcQ1QxDboqrcpMs9Rw52
         zR7EJi6LJSjS9u2eQZvngsSYMv3lE54qkX+SS/db5uJ1+VBbHFs0ixbxoVXXMHbpf9L8
         St5TZTJCtFRxw4aniSO5EI+7QqQYmA/KhNAQz+5CtliEzup5Iveph7MEj4ByBood8Cxc
         JlTSPXrLJJdNPtlUqmQDesRD4sRKlZcWsfkHdxdrfulTPogcz8PmjDLTm3UUSdl8lspV
         +Slw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797711777; x=1798316577;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4VP+Y/CBHagLx+UGjbTTwqYzlPKSSPAbEJKKWoC+f6U=;
        b=FRUZiJxd6Qrlg5qw9Kbp3z6eaL6sjqS9tYl3Euww3iOMZOPzhcVMt4awdSNfrWEYL8
         Z7wOM2LTLiOkoopsCBOoNw4NRiBjUhHxw5thaGHYJXAo6XX9+CQz/LBHrJAeyX1/RKB7
         6sTvVcpwOwWwrWEbypXkb9SkMb/jzgb1qWBi7psJY/9abaouz9hmn1je9NFwYWFdalDn
         BPSnYpNxKOkN2/N2Wq3N17v5OESnSvum2xBrxxGE7n8LnoHWV+hMjKjoN7M3nZGY1vBa
         jkdOoLpjMeLEOEIJ2syFCFcKQeQ/esYWXQB00mwdOu1RCQW02XzFy6zCaFEW1EpNz1O4
         oPjQ==
X-Gm-Message-State: AB4q+uEwHN130wtu4nmfWwvCyZm3gsjmf/vYWnBqsTEYa+J3ugHpB4WS
	0k0s9Ykz5cv1jNvYY/KUWpovDHGjbY3feUylqM+FUlthIDl/rXAZlRFyW418GvAcMQ==
X-Gm-Gg: AZFdTZeKpoe3kWDotekMtq9XTpbkVScqc9g6Dt8pEyiBdg0MgLL+NhcCSDtOtkrFpT2
	u+yzfVBKtHLZKpODUnhURRU3H4dRWu7Bksg7090qdAnYh/2P92ykuDTUEAk0yUT1Rd+o6oKyGXN
	nqrTZEgZVIlAhuokxXi1tA162UZYXIyvoWL9J+US4HKFBI0tHSyKnHXT5YGGrK8cxhxLn2bmHHj
	bUcuSBzKmbXlP8bv9LijYnSi+J6swfgzvSDZNN9LAPyO855t/5P2iy/LmqElfqZaTDVfXXwZgPk
	dnxi9mMHABTkHeHJZ7orUVjFPD1kcZX5I57HYA8x92NoGMFyxuJOD8g0E+fisC/zx3j5niCOfYh
	xBCwyb5B26Xw/9/+PVuVsYITjnMTx8xV045k3i5e3tw30oFWs8DvDvaY+46KRRfWjCOdfaw/SzS
	tdjOuUrf0hR249tbUBN4ayniCeYRnXx4Iaoh5fFA8XZ1SxT9JthPBYOmmNt4kbCoDmVaLFnXezS
	EPM1oPnfnlaAMmi3Jq1V9KJURWk9MgVHuAY5QX0K+beBXGfLbrrXjq1swyhXSKD9N13G4sL1ys9
	/d9Jk8CTuSiNFEJDdy+8OTRXS4a5mWJVgg+XTa4N2xDEOAa8GAm/vcQ8azRaClULT1xWc6J9wV+
	rRvetWArzGOMSsYZTriDts36o/AdGYxibkX88guHgy7grnR8E3zY9VbpmV/UeCUFmwAqZLgOSIk
	gBdagypYzFrGARGbVQcGvbieoq/X/qKMmn7rgLBRWHH6Oe4u6QJir0Lj6sgooXw3NRxjlzGJh1v
	d7sMlAdYCc8v+3gU0YQtiDpEKt2+JBFQc9YKMkBZYkrB8WI+FjKUs3hhyVzQR2L8VlR9HiaeBrF
	beD3Z6jnyL9nXlEwGrViRMDB2URTSevwHA==
X-Received: by 2002:a05:6402:c4c3:10b0:6c8:7f3a:5a09 with SMTP id 4fb4d7f45d1cf-6ce613e50e2mr753977a12.1.1797711777100;
        Sat, 19 Dec 2026 12:22:57 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce448267e3sm632672a12.22.2026.12.19.12.22.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:22:56 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: gargaditya@linux.microsoft.com
Cc: netdev@vger.kernel.org,
	linux-hyperv@vger.kernel.org,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	ernis@linux.microsoft.com,
	stephen@networkplumber.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 1/2] hv_netvsc: delete the NAPIs of the channels a lower count drops
Date: Sat, 19 Dec 2026 21:22:58 +0100
Message-ID: <20261219202258.1688717-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <93b9f942-2d5b-414b-82ed-973cbebce681@linux.microsoft.com>
References: <20261218155018.993217-1-julius@bairaktaris.de> <20261218155018.993217-2-julius@bairaktaris.de> <93b9f942-2d5b-414b-82ed-973cbebce681@linux.microsoft.com>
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

On 18-12-2026 21:20, Aditya Garg wrote:
> 1) cancel_work_sync() can return false here. If netvsc_subchan_work()
>     is already running, it fails rtnl_trylock() because the caller of
>     netvsc_detach() holds RTNL, and if the cancel comes before its
>     schedule_work() requeue, that requeue is dropped and nothing was
>     pending. num_chn then stays at N with the sub channel NAPIs never
>     enabled.

Right. v3 drops to one channel when open_chn is below num_chn,
as you suggest, and names the case in the commit message:
https://lore.kernel.org/all/20261219201701.1672758-1-julius@bairaktaris.de/

> 2) netvsc_xdp_set(ndev, NULL, ...) runs after num_chn is lowered to 1.
>     If an XDP program was attached while subchan_work was still pending,
>     netvsc_xdp_set() took num_chn - 1 extra references and installed it
>     on all N channels, but the detach puts it only once, so N-1
>     references leak.

Right. netvsc_subchan_work() lowers num_chn with the program installed
too: when the host grants fewer sub channels, and in its fallback to
one channel. So v3 does not reorder netvsc_detach(); instead
netvsc_drop_channels(), which every path that lowers num_chn goes
through, clears and puts the program of each channel it drops. The
order against netvsc_xdp_set() then no longer matters.

> 	if (atomic_read(&nvdev->open_chn) < nvdev->num_chn) \
> 		netvsc_drop_channels(nvdev, 1);

v3 uses this check, after cancel_work_sync() and before
netvsc_xdp_set(), which then puts the one reference left on channel 0.

Julius
