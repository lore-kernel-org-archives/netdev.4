Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900348;
	b=vSNNKJyaF4SUOye88MiYlXKFfkSrw2TUlHMc47wYuEntBMmgVaG6dhRNEimHdphxXQ4r
	 5lhh6GjS/pWCR0LWUADXL4ZlsuHN/UHHtwdYX2avWdp3v04rv4qIVVXHmy2hd5SaLFqy/
	 4xGSdrnm6vwkILFtGaO8EOWXR52p/L4m94S2cdLjwfmOyk1vZkTjkL3hNRJZ7lTm3o7iD
	 5Uqhu7x+Cpa+I4KGQZ/sVnqJcTqP8AANyN9wXwnSF9PWFkJpK7eda4Ye30NRNYBIC97Sa
	 gmf2jLrD27yiW36LqHLcqs4INuOvXIK/3ORR8lPWCNkFwwhrnB4nvCvXkfeHocyHghQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900348;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tM0bLW2evfD0VdcKzu5G0uzqzwiCD06tgX1/yYSyfBA=;
	b=mxxM6XLu/toS8/WimyKClaKnHMGcILUUd1YA/zs5g04OJw9NjuXJr6bplYWwQazxJwvx
	 Vtx5NEhZ0+CAOsRSatVlSGK58iLW2xvbURuedxLkRHoFpmVFMwiMZTje/rAudK5U8CfCw
	 QMcZXPoTrNrfyb2QnnsZhiszaD3bPGtqp/A4Sakdv1iqySbpg7WZjlJy2HgxoqtCJh/T5
	 dsNF/O9EK8rXFIRIiMzO1I4xjhTOnPIlmQE5KrtTXWPWj4Hte/ZYWzVs+kIaegYVFx9IZ
	 srh31DXqVddIjgxI0KTaMw1Hzx87Eo2p9PBfQB87ojR703cEpkZrN/dKosxpIlncx1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=C4MwlmFr;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bi3tb42I;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11BB9606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11BB9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=C4MwlmFr;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bi3tb42I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796900348;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tM0bLW2evfD0VdcKzu5G0uzqzwiCD06tgX1/yYSyfBA=;
	b=C4MwlmFrPjuXR8cVG80olVwm7XHhPa+RKFeBfQoG3qYELc3+yvpYLeYp18oB86HzcnomH4
	V99tc77dKowzhgtZZoOV6mZ8Qds2bdPYcO7e05vEZuQEwjCmoMvBqzYvvvizya3aIv/gK6
	rZdDaEXl/eVKfr5g7AdLeX/3Ejf0mKk=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-596-hV9kQVugOfyTAdEwoMXrSA-1; Thu, 10 Dec 2026 10:59:05 +0000
X-MC-Unique: hV9kQVugOfyTAdEwoMXrSA-1
X-Mimecast-MFC-AGG-ID: hV9kQVugOfyTAdEwoMXrSA_1796900344
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bbdd4beae6so4624955e9.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 02:59:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796900344; x=1797505144; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tM0bLW2evfD0VdcKzu5G0uzqzwiCD06tgX1/yYSyfBA=;
        b=bi3tb42IZcNQbfTve2WX88eLuhGPE9hlly09Ul6N80r/c7AsPku5Qx/bjuD6X8Fgt5
         Vs03Q0DjDY91kKyhWTBO8LPS9ehCzf4lK3NP1Io++5MpKGw4pBcBqGnRrS4BPxZefBOF
         B+a7PP/5sAvYUUjrM/Y4ZC5srJI/xXnwp/MvRQkWpxFwA57EGcTvN0d2KQFDHs1rnppF
         ev9xHQWB33dWOO4iwdrCbkJncCA6n4bMawCadxYHeeD5RqFHU9GFJato8ObN6RfFCuYF
         qU3EQUvL8psD5Bak/zNVy9Hq2pThyJwgrOzrLQIT6rV0VqbXSiIWllUhz6vXuQHqXB2D
         XaDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900344; x=1797505144;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tM0bLW2evfD0VdcKzu5G0uzqzwiCD06tgX1/yYSyfBA=;
        b=qwmo2NyhtyKSH7AXKIvCH/8LgDHv5uK30WRqNO1VnVQHjwYazR5qo9oCS+sF49qmG/
         Kzj81kujNoY85PshkA8khKSMrEc56WXcuW8hnohyzbxvRYgcPddynfkKL+0Llwg4WfaA
         CbIfem6MGPig5aP+FPfrnRTerFKF1/xFjWfUnZ6z0qJDzQd8IjUnT8jgJval3HEH0w+s
         DmLcKp4Oz3jzNE5bpKwGMoJezQuCxVk+6r8Kl0gQfkPFTPLothW2SVmRhCg6Wvf7jCwP
         Q2jeZKLvWIEKvO3GlhJ+HoiYbMp50pwAet8OxROwqFgJ2KXbyE8LC+9kR4DLrO9uFTKI
         BwEQ==
X-Forwarded-Encrypted: i=1; AL+hErGu6+rhlawr2bsQFwiM5yJkW4mUEmUx5NDC2wo5Z9EkNjlxclccmt9tojmC7aW3lVOEcBcpTno=@vger.kernel.org
X-Gm-Message-State: APuU4Z85g50+P/7Kkx6clavipjybRbB6S4sEk/LMUsa/MrciBlBZ+uAR
	UIR9WpSkznQifHIlWrk6XUiIfbIMHhtVq1MdmTOEsvE+Ca04wM68a3FNyHFJ0F6uJdk05nJhOFT
	uIWtfg4TywUAp7Wl7ne7Sg6MaZp8SADGjdeaPPJD3DldF58xW3gJDa6jZ9A==
X-Gm-Gg: AZFdTZcxYtM250lrAK8pMHJi6hQ8PatgofExnpBjbEpJewCFSZDlrAQKdYQgwne976F
	myDHw7iD4i2QecWjfqs0QithL/TlPXCiKE41pZ8wAG/Ae9HmhJDqMjUaW/aQOwr35bSRFnj/k98
	1sEjQuRFUnp3WTMy8Q65inahz7AUAXCydfcdUbAxvP1UpUirkD7dHF98Sdt+Sf5eYZ+fZMLYbYn
	hV5jMbtd026s0MUvcV9hHrYBhUgSXlIzJ9HhX6xFdZLVPimso6VnBuAcKyU/6r6r9E9XkDdkdEI
	uwS83CLt4tf2TN1yrT1vTwo+02SZbKAA6in6HYM/vUxe9oqsywQGv9Y9a4z9sVFCOeLmciO7sk8
	uoOLOu+H6szdXbS9HJ24ZY01m5NC3M6gQ2A1EiKPuuOdJKeggv+4jndb1sAZ3IP3sIv7ayzmaN2
	dHOf3yvlXV1lwjlUiIEmjIXnDwghFbzOLhfmiAMkAjuMSv
X-Received: by 2002:a05:600c:8715:b0:4ba:4928:8aec with SMTP id 5b1f17b1804b1-4bc19d6bd7emr39750455e9.9.1796900343780;
        Thu, 10 Dec 2026 02:59:03 -0800 (PST)
X-Received: by 2002:a05:600c:8715:b0:4ba:4928:8aec with SMTP id 5b1f17b1804b1-4bc19d6bd7emr39750085e9.9.1796900343364;
        Thu, 10 Dec 2026 02:59:03 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca73ffsm12192382f8f.7.2026.12.10.02.59.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 02:59:02 -0800 (PST)
Message-ID: <27cafb44-9e81-460e-bfe7-346ebcd34858@redhat.com>
Date: Thu, 10 Dec 2026 11:59:01 +0100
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
Subject: Re: [PATCH net-next 0/4][pull request] Intel Wired LAN Driver Updates
 2026-12-02 (ice)
To: Tony Nguyen <anthony.l.nguyen@intel.com>
Cc: arkadiusz.kubalewski@intel.com, poros@redhat.com,
 david.m.ertman@intel.com, marcin.szycik@intel.com,
 przemyslaw.kitszel@intel.com, willemb@google.com, andrew+netdev@lunn.ch,
 edumazet@kernel.org, davem@davemloft.net, kuba@kernel.org,
 netdev@vger.kernel.org
References: <20261203002248.348492-1-anthony.l.nguyen@intel.com>
 <364202e0-0619-401b-8192-b77942e57164@redhat.com>
 <6d250ff5-4144-402c-a1cc-88f62c6c1117@intel.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <6d250ff5-4144-402c-a1cc-88f62c6c1117@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/9/26 22:23, Tony Nguyen wrote:
> On 12/9/2026 4:12 AM, Paolo Abeni wrote:
>> On 12/3/26 01:22, Tony Nguyen wrote:
>>> Arkadiusz Kubalewski adds support for an unmanaged DPLL interface on
>>> E830 devices. Enabling users to check the DPLL lock status and obtain
>>> relevant configuration information through the DPLL netlink, even though
>>> the physical DPLL settings are hard coded within the hardware.
>>>
>>> Petr Oros improves generic DPLL pin descriptions using firmware provided
>>> classifications to assign unique, correctly typed labels.
>>>
>>> Dave Ertman corrects the driver's reporting of maximum traffic classes
>>> when it is 8.
>>>
>>> Marcin Szycik reduces an excessive memory allocation to a smaller one.
>>>
>>> The following are changes since commit c63b67b946fcd4efb24439f70ee081dfa485dc40:
>>>    tools: ynl: reject missing regen path argument
>>> and are available in the git repository at:
>>>    git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue 100GbE
>> Could you please comment on the sashiko feedback?
> 
> Arek responded to patches 1 [1] and 2 [2]. We'll need to make changes to patch 1 but patch 2 should be ok to take.
> 
> For patch 3, the comments are low but we sent it to net-next since this was found during our own development and we have not had any issues reported in the ~8 years that it's been there so it didn't seem like something that warranted net.
> 
> Would you take patches 2-4 and we'll send the updated patch 1 at a later time?
Ok. Please note that the above implies I will apply the patches (as opposed to
pull them from the specified tag): hashes will be re-written.

/P
