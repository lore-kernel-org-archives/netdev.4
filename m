Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974671;
	b=pA5euKGHPRz9RpTx0VAbZSeZMVOFwh9fDFjcu89ouLx4nEwVETtwGs8oE6cex+n3Os2D
	 JT7ypQ9yfq8Wvpl1KKNAq4Rqerx17tZPmqaPPaYvS4mXjC3RJeSn328Vvska2LfT9oOUM
	 d/+OGSaTXt9P6pSbBcdEzwI6duKfTYZQoDhGdVWqwely5KuJUB8QLFm04ehFKEdOO1IJq
	 DCE6bIzgjA7zgLvJ+X5g7WSyFmssWGHzXWNEGk4bnvb3ccY0pOpR3OSmRUY16+RY4JNQb
	 3MWJkLjHTZlwCrjHljTiPauLA0rV/xmsXRL3HkrXvfBA+plRIc85zQQLmHKJQ8Z/Vqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:X-Mailer:References:In-Reply-To;
	bh=0JjBUE76RcgnZyWq4t20RGn10anypf93rb+MYZJC774=;
	b=ShhjoO2L+oScvqjAyyfDXi5IuFQFOn9viFnQaCjTqtjTCMDpnFw/i6rafaUJN+X8glEc
	 jT1vajG9XsQ5lNy+6EqcylYuWblltZPICsOi5pnU2skkSiKBzYK//pfMfV2OrywfYCVOy
	 bMkfl483qOkFmASQb+bDpmSAcFkna5DM8ajad5JA6yVtrBQpEHoGFQanHnoRVulUk+hZC
	 qVcvYNXt+/ZwhvafpOnpBLo4zjxQPt2K9RFJDeyT/GUtcYVmxbD14WR+qiDY/at7SJ4P5
	 HBGvIQj67pxwcyRnpjQfZIhSzDjA74LCJRSmuudZI7O62j9/VN7rCyHs5JUhyg2FM4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gbo6uiBC;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F52606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 21:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5F52606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gbo6uiBC
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94b0803169eso108070285a.3
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 13:24:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974670; x=1798579470; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0JjBUE76RcgnZyWq4t20RGn10anypf93rb+MYZJC774=;
        b=Gbo6uiBCPMfGTeit4qf+AftX5iGtoJcGtqJTfyn73oTe3MQ+VccVEoPD/T/oFhmxPd
         YDaP4Y7MUvxbFenBVIUh12ZmWDh9h7kYZat3j5c5dq5QQU97GTKBYdxsNB+Y8bWrBmB5
         AjpappowgtqLCESqJeRmHTwLePTXba1WYSNwtVTbOHBy3UvigtaIJLDL4t8VrtZR/Cb0
         Xslqx85ECMtOvcXDqr4yZfa12OxtZBMhyGhJtfun33lATSmHST/4vawX46VUljP9PU4b
         wJ8Gc9aCpEyDdCzc/REx+/aAh12DCAuHqO0qj8TAn75Og3FDyB7ZToRcvB9NxZeDdU3k
         TmGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974670; x=1798579470;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0JjBUE76RcgnZyWq4t20RGn10anypf93rb+MYZJC774=;
        b=tfYNlau4gnS6uH0BDhWFbx/08xrQMvUIukzq2csU6cY+smzt3kL7GYBgd2AXfVNAD2
         D8+UtN4aCCzz2cA2zLLFWTtYciZtGpG6BkOKOhJ4iLns9OMiZD3QQUKGWljaUa9CIQU6
         sNyY7VgKjtWy5Pjw408Z/BgVCSd9e2qMBeQb/m1rz7O2Mo+Jyv9nG71qaUmO5H0T+/7e
         mTLymP3/NX9GOyUtbuaxFd6sdIaLU0KDlhMuOmc4tpgBplfrea0NQb+Wacd99/RPJMTU
         vnWq2ooE0z8CSJDWHXC6RwabrwAG+EmjVqid1LyOmoFo53u1dwh36VI582aMAhxQIk+9
         BkFQ==
X-Gm-Message-State: AB4q+uEoJIA2bVjCedGjqyccEamd12/jpDQVZ1Q42DHnGePFfML6ofRS
	FdWnNlmhCIZn5Ed+eksgzRAIi6FQX+9vBLtIW2GF1C1B0LUa3PjOS9MA
X-Gm-Gg: AZFdTZeOjx0nSK1phq0kj+dj3JZH1raVuQr49EZ6jgs3onA16ORlNqzyztTG1iujfcz
	vsHao8fKUxOf9tOCuz6hzB7nCPQ/120HM9gmc92nPzaxmNeq3FuWM8QagpOY/BP5mzL+Gonptsb
	HatEUwfI2CbSJ72gYz+ttEO2fLPy8VGYo7Q9Xk+fO1Bf+5NVJ4QlM4szdJkM+idflqx3L++FzP2
	vwrZctnyH9I7xZ7L2L+pAdzSBPrc0ZTB5PnKxx+aWirmbivALpefq6aQQSDw6lR+cqFZHa06cNl
	K/VZPXeUK7qpK5I0oGIGDuhhwGDq29QLTLYdwz/Fdect01XRI+m/UsfdpeFDq5QW4ecay1r3odK
	hcaBs7YGwbU9cnkKDVAqEFbo9zM9xp9Yxa+nUsXtntFAi58ToLUACqvgTIOv+VTZQbD3QG1SQah
	G6Ckj7A6AVdSZDHJgA9E8neMLxSupjnARMueWGXX7fCy+Y4YFkjcQnR/BTdbPePKxA7uhmuONQO
	6L6gVAoAh7MOxkVMLeqFLLu/EiE2tvrY2W/ebWYaLBqVVLtGYeoACcFqLY61qIWAFB5c+7rMWqh
	WjUupN7jBGaWJMI1VxhEkUGQHhoit/ZDVnLj
X-Received: by 2002:a05:620a:3726:b0:953:f9bd:d7e3 with SMTP id af79cd13be357-9562b83ebbamr650887285a.40.1797974670011;
        Tue, 22 Dec 2026 13:24:30 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42b27csm888907385a.20.2026.12.22.13.24.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 13:24:29 -0800 (PST)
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
Date: Tue, 22 Dec 2026 16:24:28 -0500
Message-Id: <DNRKTRZCAZW6.2YZDHOICBTBQA@gmail.com>
Subject: Re: [PATCH iwl-next v2 14/14] idpf: psp: add psp tx key
 registration
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Stan Iliev" <stani@google.com>, "Tony Nguyen"
 <anthony.l.nguyen@intel.com>, "Przemek Kitszel"
 <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>,
 <intel-wired-lan@lists.osuosl.org>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "David
 Decotigny" <decot@google.com>, "Madhu Chittim" <madhu.chittim@intel.com>,
 "Emil Tantilov" <emil.s.tantilov@intel.com>, "Sridhar Samudrala"
 <sridhar.samudrala@intel.com>, "Brian Vazquez" <brianvv@google.com>, "Li
 Li" <boolli@google.com>, "Alexander Lobakin"
 <aleksander.lobakin@intel.com>, "Daniel Zahka" <daniel.zahka@gmail.com>,
 "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, "Kees Cook"
 <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 <linux-hardening@vger.kernel.org>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-15-stani@google.com>
In-Reply-To: <20261216102331.1525250-15-stani@google.com>

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> Add idpf_psp_queue_insert(), which queues a TX key for insertion:
> - The key reserves a SADB entry, released if the insertion fails, or
>   once its SA index was deleted. An SA index that couldn't be deleted
>   keeps its SADB entry, as does the SA index of a late insertion reply
>   until it is deleted.
> - New TX keys are refused with -ENOSPC once the SADB or the insert
>   queue (IDPF_PSP_INS_QUEUE_MAX keys) is full. The RX SPI allocation
>   isn't refused then: an RX rekey needs no SADB entry.
>
> Signed-off-by: Stan Iliev <stani@google.com>

Acked-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    | 55 +++++++++++++++++++
>  drivers/net/ethernet/intel/idpf/idpf_psp.h    |  2 +
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    |  4 ++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.c   |  4 ++
>  4 files changed, 65 insertions(+)
>
