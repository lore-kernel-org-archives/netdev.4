Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974635;
	b=uHvG3ZLsVp8DapimtS4YrjE+yqhosoYsTnWSf37ourZyynCdMn1wq8kk6gyrduyTVdQ2
	 jsmXxHyE7HAfREIMPoF1Mn9nDIpgan6XFfCNMCm+Za8I8zvnnwKmQ82IcWMPi8Y/YJond
	 o+ZPWJGsV1DDEY/V+CYyPfZjRYfJLw0rBzY4M3k+9yjI+IhFrsKX9n9EFPAKz5h+anMXS
	 Phng1627gtGiaV4L/BXxY3yN1xUb51N1t2R7kB2ItANUpvIAHmkPmv6Xc3wdc4GIA90YL
	 ObXp51XWcILIs9fLyON0vWcb255zJdnBnNVB7RoKWcsHHZbykSSfKJmxgT1cCYMmC6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=+R5J330AdDLmgDrvtgr44zjssDngPIA+Xq4Dn6wNDhM=;
	b=Mu55ofJm8HzCvaMwcBTZ/hEoNwV/9z7RvDlDvFF/gvMexKXawPG5lCMFgvHK5+uaXBPZ
	 /fxHUwCgQhuufusHx/QyFNfTCWVqz6pEnl173Q/un6uGnWzA3ZltQXiOL4tJpfkXxAq61
	 UmnzhMfUXW/DZfzEq3enithDIY3Pw3NVRrb0qWeRXZLrzILjA6uUqgry71fNEB0BKspq0
	 aSwEsLsB9ZF8CFLAkmEd8BnX71kl+6MzOsf2mS9iPkhBqUXet9ziyirMspiC+7zlIt+7y
	 rm+ldpw/YNS7Kt6scTGpv9P5NoKQY62N3/gxd7vSWZUN/1Z/+aiyx0V46WWLbA3Vguw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEMgwFsG;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90784606A334
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 21:23:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90784606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEMgwFsG
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5608ce4f308so13892481cf.3
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 13:23:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974634; x=1798579434; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+R5J330AdDLmgDrvtgr44zjssDngPIA+Xq4Dn6wNDhM=;
        b=hEMgwFsG4XpcBzwZWrn5zXxxDKNSItOGuKccyGulgDSctJyHduaXPxfobZaSM9BxJ7
         c4tF7cmVQx/Vsi2W/9cXC7mtl+lxYBwQNmxg6n7htt9prd5vUtiDEDr30XyG48nHt2jO
         GgHuMuV9Wu+9McYj/S9pDJ6WF4qFZ7ZtEXPmdYY/gpjWUNPwYirb148W9RmGy5+ltbS5
         8ARXagMV/v+RtfYzCgJE5saymhk7bNHhIKf/QPkIvur3luzm5VrGN4zgqfxmYYpl4L07
         qEjGVEmCnHBq9LzXDKjHdhIBYTRP6VqRTzgaNCEXoW6Hm+F333Je+mjsmIhi0I/zb/Cj
         5qNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974634; x=1798579434;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+R5J330AdDLmgDrvtgr44zjssDngPIA+Xq4Dn6wNDhM=;
        b=xwAC6I7FlfoGwCgPhl/Z0XgPDAsgtIgsXcGSZxhcqJIHz3yIRy+SscbOUxRnAY1GbE
         EKa/c1uw9pgSYIsd2xSEJURHCRUkckXz4kAKEIM9X4f6V++HD1oCIKwpEI7O1ECO8Bbe
         UizyM3bBYA7N4Coh6l/XzVBydNJkOOExePUORo31R9fl9+sFXwDw5dokH+CHyYr7xX50
         BqbZVJtqucT4xp7hMr8xuEuQ5vEnklF11NBk5YOnT3ZjHRR92LBQWRf9YWqQrfjCLRuA
         /PVuBUnUwQq23zZB4KYO5CsbfXRr6W+fTAHSvwpT/KWbOR1Kh+HXvLWZAzAlxEUkgSq8
         S7Cg==
X-Gm-Message-State: AB4q+uFig5tw73sc1c3xdpStVPzRafeuCk71T8ds1KW1YHX+VtYQuOMb
	I/2Ch0upJ6PQ0nO5wWegV3goM5kJxW6Dtx2rM0i3qgT4hNEHHFkXPc+a
X-Gm-Gg: AZFdTZfL+all1NnaTl8s3WZo/B0WyhX2oYYNUIg2Y7Y1FJOV4LqJzlDcx/7AwJEgHzf
	dzVtL5Bnd0N6az84YM1MJ8N/pdpLbi10Nez4aYJ8ZQWSUgzNnLsbA6UwQiyomzy9P7WJMJW/ovd
	wsyoQL1R6qtBlp8L/SL+DZfZ7DDM1sM+Hse+jDvrSJsQfZdpT9xvZAENdDdXlNhjsb3JbfJPcxc
	hBzqHugKXSaDaMdXBUAn03chMurcBda/emhvjancqTFEUmxQXiqUFVzq9+yurqKrOGJG6dXwkem
	SYJJsgHF5jyAieVej+9ItaQhx1erFIlrWmQ/ntLDDvHVLrHwOx7IHMxWenroGHA7iHCQmaz+iA2
	ugQWbTwXf5TPsydoC75d2LqqEvm9JGLl7uSO8U2YjkSf/p4tL5SIDR4li4Z1/UqD4tEyRM/8fQh
	ZoJ4EDnUTHbhGCsvAOm56pXhCX19Wm8/T8C1xVbJ+fLymKzaLQEMR+q4xNzqHF5/nqCuhmJLP/W
	G/Evvebmd7f3bjX/HCopiXVT2kiXYnqMQHqANdMBT6BDSRJ0Z5ZyxZhnWUTevkN3si0oQAy3/L1
	4Dl16jQlRv08YFU4irmmBjzqRTIT8A/fzYuk
X-Received: by 2002:a05:622a:8d19:b0:560:288f:baca with SMTP id d75a77b69052e-5608f3d4c3cmr47858431cf.8.1797974634491;
        Tue, 22 Dec 2026 13:23:54 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm16296936d6.31.2026.12.22.13.23.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 13:23:54 -0800 (PST)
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
Date: Tue, 22 Dec 2026 16:23:52 -0500
Message-Id: <DNRKTBGM795L.2IUDG625IU1SR@gmail.com>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "David
 Decotigny" <decot@google.com>, "Madhu Chittim" <madhu.chittim@intel.com>,
 "Emil Tantilov" <emil.s.tantilov@intel.com>, "Sridhar Samudrala"
 <sridhar.samudrala@intel.com>, "Brian Vazquez" <brianvv@google.com>, "Li
 Li" <boolli@google.com>, "Alexander Lobakin"
 <aleksander.lobakin@intel.com>, "Daniel Zahka" <daniel.zahka@gmail.com>,
 "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, "Kees Cook"
 <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 <linux-hardening@vger.kernel.org>
Subject: Re: [PATCH iwl-next v2 13/14] idpf: psp: add support for psp tx key
 insertion
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Stan Iliev" <stani@google.com>, "Tony Nguyen"
 <anthony.l.nguyen@intel.com>, "Przemek Kitszel"
 <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>,
 <intel-wired-lan@lists.osuosl.org>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-14-stani@google.com>
In-Reply-To: <20261216102331.1525250-14-stani@google.com>

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> Add support for inserting TX keys into the SADB:
> - Introduce struct virtchnl2_insert_psp_key and
>   struct virtchnl2_psp_insert_keys_request.
> - Add the insert queue, a list of the TX keys to insert with their SPI
>   and key.
> - Implement idpf_send_insert_psp_keys(), called from the PSP work,
>   which inserts up to IDPF_PSP_INSERT_KEYS_MAX (101) queued TX keys
>   with one asynchronous request. A request that couldn't be sent puts
>   its keys back in the queue, they are sent again after a delay.
> - Implement its response callback idpf_psp_insert_keys_cb(): the CP
>   inserts the keys in request order and stops at the first failure,
>   the keys without a valid SA index in the reply are failed. The
>   callback queues the work again for the next request, so the work
>   doesn't wait for the insertion reply. The deletion request stays
>   synchronous: the next pass of the work waits for its reply. The
>   callback stops the insert request timer under insert_lock, so that it
>   can't stop the timer of the next request.
> - The keys are wiped once the request completed, the request buffer is
>   freed with kfree_sensitive() by idpf_send_mb_msg_kfree().
>
> Signed-off-by: Stan Iliev <stani@google.com>

Acked-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    |  16 ++
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    |  12 +-
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.c   | 194 ++++++++++++++++++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.h   |   1 +
>  .../intel/idpf/idpf_psp_virtchnl_def.h        |   4 +
>  include/linux/net/intel/virtchnl2.h           |  35 ++++
>  6 files changed, 261 insertions(+), 1 deletion(-)
