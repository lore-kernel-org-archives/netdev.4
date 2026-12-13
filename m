Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148769;
	b=p1aQKwHXAjDSB9u/Ztlw3lQAx6KmwMXwianXAfmDpSevQb5TsQP7AileouUsZs95txZS
	 QxIzt+tJvXDG3hFaueHDU52RHCrYOLOWNmAb+Kh7j/By2hXMVC0QcPChffA+1Z3ehQaqP
	 g7nswNO72NggV1wOSTbsGCiMS7kZlaFmRdd4/+OehlSWynMkGoQUoXDy2AUdYs6yW2o6l
	 CsTeUB5yUmYJqaTw0raFfavU+FOEFod71i1JswRe6PgoXYcVsLuLOd9TJ/QRXRXpoLQGV
	 tqYvprDuesTW/kquabFWLmcTyIMXJRuf7TYpnfV75pght0F83sCWCEfBtE8caYoPmoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=quA15kYkxUraqRdiR1TaGaopnrXQuZGLADlxdyV1b4k=;
	b=M3a6Cq8eaaH5Ivvp5/RGKVu1qd+kjXXDd12mhjfxK5sb+VO6LZSiZqUNPlN/DpaJI7Dr
	 AiEKXhJ6vgg5Fqg+pyy55y/kXVjMNbz5RgnrEkAfrpg8T19E+3UB9hCPetvMA0jCrwdQd
	 kwbwm2jY+08psGXsio9mTl+PRWqGOUsAXivYw6c5fTBV4CDnkT6EuzIuMX40G87617xro
	 1+yxAmtx/zxSMT8Zl++uGz4XlxDrX8oq1NaEAQ4hptuS6f+LHGCHrAEq87I+D45S0k7lE
	 lEgaxJbrRfLT96g42TWK839Lc5EpeDjpnlQ38pCuT+XT6JVtijHaI7ucTNxvUt1/FZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoqmAqOB;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6870606A329
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 07:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6870606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoqmAqOB
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso4944078c88.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 23:59:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797148768; x=1797753568; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=quA15kYkxUraqRdiR1TaGaopnrXQuZGLADlxdyV1b4k=;
        b=zoqmAqOBNAzESNTt1EHXL+tTZ2KkJYi/Rt7JJ8Xd2nTAlF4JLpu7amrzVUWWGkq1sj
         vPCRt4h1aG6Ae98ow3Vo1hJsB6TNLCRV7/Bf4qPWmjGit/gNgot5wLFexgbWAbtf7FMm
         I6lJyn2rJWwdm68T55MIYeV3NzjtZP0Vo46dL9vkD5fI4sGgh62w0uWswrlW1AuHlb8P
         wCFM5uXYwlRjW/3Ju0HCBrAEOj55E0whOJXB7ueTP7R9o7XwVIzbuTJ1AQtDJULIvfNE
         +en+xQcyPSA6W5NrIzQHx3Z+nQccst60oiTO1fS5ZgTScqvPKWFwEpkSrHmj/+fYPA+w
         UFMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148768; x=1797753568;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=quA15kYkxUraqRdiR1TaGaopnrXQuZGLADlxdyV1b4k=;
        b=qfItNlSR0zY5t24tMHXRB4A8OmF0iXhu904R6jCoUjqB21LThuhScbdRUpj4xfNdC1
         jVQHCtyJA8J68GxQKh6V+5jtR08kwieYiSj3j0iO116F9VxEsQdZVqWUmv2gP+gjzJRG
         9FUswfaH3RXiiCJQdkVk2trDrPS2LK0rwlTZAexBc+0x75E2mKXj4kLeQuFjvQlshTxv
         eqssZbXpgYyN4Sdov1a+sWyciOrnzTszqVPP8wzF+JGhJvc60292e8L2xnSMz92vtJdi
         6pXu0z9obMRNSq0EkYYAAUMrGR7CVQLKPikD81W+bboQsmvZ20MY8WmHtpLI3XctvOCm
         X0vA==
X-Gm-Message-State: AB4q+uEOHrQukr3jqjs2L5fDF3JAqSLwe0k+SiO0cy14XuQAu809UDvF
	sWj2YRJ+Z2h4Zn+0F6bfevoPuV+wmFi24XFkgQKQNNCnkCD8oPxaTQmJ
X-Gm-Gg: AZFdTZfIfFEgViY9d89pkEcEveXalWdDKj6XcxRgb16IkxrRg4oaU2moiOJiRa8SaGd
	jubxIwa6Y9l8JVCJoh9kW76vjG7k8s88AJbRjj9b0aD7IHQO7Z5Wacu1iaXq/+YLVfZPPTJnsT/
	CnJVRLwdapfLOrtb6ECJeIQVqQ7GTLccUA+c+54Rx53w/EN+zZmYdUk0D/nJxOqg8iPyatbmTuy
	oLeg2X2IiAwRWAK651fvIHwXEk1FQ8xpxohOrUIOpEXiQ2zf/68P/tOobxL1km0/7jtcLBoqLl7
	XnSBP1uPwZmmiliMV0zRFFSUAC6cxIRFN3wNgVSa0yZq84aLMjQUjsI11NTIAHKMhTR8vwLRmrj
	oFl/X5VMUWYUqQYBI+xb5msSZVpcXlCH5jxRZ0BpDlTUdC/iUFjzDRtLjLOqKKIas+Eg8CL2rJx
	wHfLifMYgIRa+LYIAGPz+BEsaki76uWaUQWZrRMZECDE6SR/dLbV4PZ8ibh3z3mAXXUtvryJ9Fx
	86ZdZo9Zj1uLrktes1DYpCIpP8gx3ejqw8sk2t1EhRYiFDXIKpjCBOzsP7AxdR7T9YvSd/u3RVh
	2AULtPporbf6Bl8qZ4bDpMo5dh6bV/J+87VNVe7AU5ggP8HK9kw=
X-Received: by 2002:a05:7300:7c0d:b0:389:9f31:5600 with SMTP id 5a478bee46e88-389f640099amr4921562eec.38.1797148767689;
        Sat, 12 Dec 2026 23:59:27 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:66::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d763csm20124069eec.16.2026.12.12.23.59.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:59:27 -0800 (PST)
Date: Sat, 12 Dec 2026 23:59:10 -0800
From: Narcisa Vasile <narcisav.kernel@gmail.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next 1/2] sit: use gro_cells on receive
Message-ID: <ax5QTsfRC42NsWEE@gmail.com>
References: <20261210074300.10401-1-yanhaishuang@cmss.chinamobile.com>
 <20261210074300.10401-2-yanhaishuang@cmss.chinamobile.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210074300.10401-2-yanhaishuang@cmss.chinamobile.com>

On Wed, Dec 09, 2026 at 11:42:59PM -0800, Haishuang Yan wrote:
> ipip6_rcv() calls netif_rx() and sit never initializes
> tunnel->gro_cells, so unlike ipip, gre and ip6_tunnel, sit does not
> aggregate received packets when the underlay did no GRO (e.g. veth).
> 
> Initialize gro_cells and use gro_cells_receive() in ipip6_rcv().
> sit_tunnel_rcv() already uses them through ip_tunnel_rcv().
> 
> Found with big_tcp_tunnels.sh, which saw no packet larger than 1500
> bytes on sit. Tested with iperf3 between two netns over veth (sender
> GSO off, receiver GRO off): IPv6 over sit goes from 17.9 to 26.7 Gbit/s,
> IPv4 over sit from 17.8 to 26.2 Gbit/s.
> 
> Link: https://lore.kernel.org/netdev/20261125161807.88675-1-yanhaishuang@cmss.chinamobile.com/
> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
> ---
>  net/ipv6/sit.c | 10 +++++++++-
>  1 file changed, 9 insertions(+), 1 deletion(-)

Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
