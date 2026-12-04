Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404879;
	b=EEbq/F77loyUL7wiSPqL4Md5ifAr2VHRFlyJVGXjH88x0tluiioE8kUh6PppVWnlOW+2
	 3TNt/p6DLmYVTjRowGMbw5jdOsdn90BIhgAyw/edbzIk6DMsV1xqeupD7PeWeK0AMpbHE
	 PmkWvlFbl17si+ZEroZlhMCHSBNOVc6pd/zyw7PyqOCMVoltYq8AfM8KPC/grVJab/ayC
	 p0DIXa/8fFvJCEwy0GChfH+Ilsc2nTIO2rFKp+Voq6sNDene9dkJGrdLMh4jAGD/zWjzK
	 IWfx2iLelofcwlgVmLcbRMaqojFprPCQrDKYKrF7BdtfYYJ55jJojaR5YdADkgnDRSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404879;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RNbMBJYa4KEHtyLAKmxP/NYvMzTIiskqcYiS4Ysxoas=;
	b=FGSYUlqcWWO+IMsPCMsYI3n5w3Ybvib5T6G2Cki06hdKLgBPIyobyszNvhK7vcdM3qis
	 YWXmBfvEFB0laLh5XdkEaXdt6vqTtqd5TPvwkgMryHVYSTI9X14ykLx3XXtEk6lSIG3e+
	 8WLJ9T4EwV45yjqeYlmmQR9B5apSbZK7+YtwHLaT4xLzwmKTntWGuM54i7+ieui8zbr/B
	 HFPlrGbEBMb6GwoNHGvcG3zYFG/F2dNWgj0ctMrVqOejNUMgsWR0xQZxrhG5t6Glr2Y0v
	 ClwdLWu6A8oxVrJ69CD1dOhOo044Wv7WhKWaj+T1mXs4btxqglNkGKJI6UJPzMuktog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=queasysnail.net;
	spf=pass smtp.mailfrom=queasysnail.net;
	dkim=pass header.d=queasysnail.net header.i=@queasysnail.net header.a=rsa-sha256 header.s=fm2 header.b="VK/vS0GD";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=npuslhQc;
	arc=none smtp.remote-ip=103.168.172.136
Received: from flow-a1-smtp.messagingengine.com (flow-a1-smtp.messagingengine.com [103.168.172.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54791606A32F
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 17:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54791606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=queasysnail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=queasysnail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=queasysnail.net header.i=@queasysnail.net header.a=rsa-sha256 header.s=fm2 header.b=VK/vS0GD;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=npuslhQc
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailflow.phl.internal (Postfix) with ESMTP id 81D8113802CD
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 12:21:18 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Fri, 04 Dec 2026 12:21:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=queasysnail.net;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1796404878; x=
	1796412078; bh=RNbMBJYa4KEHtyLAKmxP/NYvMzTIiskqcYiS4Ysxoas=; b=V
	K/vS0GDTEiXRVzHgQOb28LdHhPYlhuWPUuk0QwaKoCvFYGWSXYgEnH3eP48nVbdy
	uj1CsvzyEKA878KmdY5z1y+5RTlE2INnj2Tu55/RftrgsTvnszmZJ7fHVv8TFZ0C
	JHewopNPb9CPLu7lYJPnnPjpDIh2Q8Qy9037Us9mjjyg9ukgvU/NOugluTNpBO8V
	9f3YCXRbKYH48xLJK0fT6Gd04wq8sFybkgX7+gSwNBUbt+hAbmXVJ56Hfic19sd0
	8zKiEl5Z663af2X51Fbg09lbiK50y7L7iMaq7+iBNd9fpaB3aPaz/GFI0KImLji1
	V3oLX9jKZzDUnkaF2Yg5Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796404878; x=1796412078; bh=RNbMBJYa4KEHtyLAKmxP/NYvMzTIiskqcYi
	S4Ysxoas=; b=npuslhQcfAvS1NXP6K6RcGMQ+tbl7+d/3Q6Hl6tJrm71ceqdU30
	vRBQ0pMlJPdMJvLJKztlBvBYzGDhY4ui5s9iQqxa4ZUdMUbMUXMDxi8PEW9wc779
	ZVD/fUf7q3/l1hsbXySmTOSJhqsm5pCiteep9PaujT9Y1JKhsDfCOWzAE7fbZdKk
	vBcH5AV0GasS4NzfUVfrDUPt4AIPdCPiA9EMydzEAJ0u/kXSXf69CZwfyYfrZZ1X
	VQqtUWUHPIprYWapDCPqHDbt0ohpftla64w7EDTeAmW8S43DVmXw/PUTuv4Na3h6
	PV5nYHvkhteW/Scnm8U3uVnvDM3C9+0nv9g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=queasysnail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796404878; d=queasysnail.net;
	mf=PHNkQHF1ZWFzeXNuYWlsLm5ldD4=;
	rt=PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:K6qC7KbUeZ7rqSN3xOzdQu+e+yN8k8OMCQwEUcMScs/Jh6P
	7Gm9TZQa9bGx1ngcgxzY4r6FgktGdCCEgGMtkxlL36yGy9oXZrCX42xoikSaKLE5
	E79c7g1dDpgaDEXDBv99mXqfq63WfXSF3gP3llXSV+o3Mwsjc2ymlTDVyYY4V/KG
	m7PQ2uRAiChQtHZ9nNf/jPoKCuKBus/Ocob2gv4ox4M3NfpmIN4VSmEMXo3jW805
	Z9hg4zuC5D/8E73Bsyv26aNgiobKypPqUOYn2AwXgTxTuonCvVtdkfNZFIwyqoyC
	3K97p2ZaxfLh9Kagxm1w+8bZyRWabZ2SN1dieDw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:TX0l3H0KPwaaXLyiS22gWYSOVI92lgZDEgD1HeV20kY=:jrsfYCpxkut0FsGBNhgQ0clCiI/48vgC9UtUj0LSc4o=;
X-ME-Sender: <xms:jfYSa5BVwOXbRHJi3YKN0Sqw-hilRJAmpBmzShhF5KSLQV1_N3ersg>
    <xme:jfYSa5LVTHYkmZBR2DjC4_FD0bFWVeccfsBunV1yVBfPUV-_f2yRuqYtjU6e899qi
    LoSSDk8SKv0FmM2ClqvmYOhNY-G9tgvQcZPQkAvZHXK2slqWXjHNxN60g>
X-ME-Received: <xmr:jfYSa4oA8kvLIgXA6RKQj47oR8nI0UigAO_pPjibeAA2u3eChfQL2Bof-iE>
X-ME-Proxy-Cause: dmFkZTEozyvHhBdIx0F3bcTR1maZw61sY7fqPbw7pmE151X7MRC2fnMn96N1/CU0ZgGlUo
    4TiGpTKJX8I0/l5U9eHuu5vUgxph1kpqHLsSzcV4z+h/WrPUQm3dX5k2F59TpyUvW/LRaw
    4apwOqLvEK+5UT9h9deQJHLJbHwsBaGO7QTqWkoGK03waZ894pTjCK/zyNuL3106UffM55
    ZuFvInnsVWzgqMo4ATXv8RA5PG/VO6a+PkjN/JfgcjlpGs6BmsRfdihS6W8p42Mcb1l9yT
    aQ6FLbhNQM/mNknxFGTq0PZpuZUndsCNEYtQrBqwISfG6XCtdhzeH2tc4MkIDltM0QLzTC
    j8a9NGTIpu74I8RcnPA2V9EVCtw6zzA2MXn05ijeLmEMavX/BpEkhe/kYiUFE5yVgFG2rZ
    JzLb3HXE44wFgbiHAhRrwbf4kD/YN8n2AdNUBGGEUXH3dsGB48curKLjgHhVSLVlsF0xsw
    1Srq0IUQcbK8pNmfbudnPF04OIMIhjvamUC36Wph0OsLCw1vMnx49+lP61du4BxxXJ+G4h
    iX6fxEZ5mqHQn/tooOcIZ5/uROXKVPkqrTh73kYTtiXnTkZqpjTSF3yflzNNnzFfKxqFMJ
    tvrnhkxyVnvE6Jw+7sInMq1LD0TPF9CTV7m0aFcdNbB6KjQXHtwcKe2yDXBA
X-ME-Proxy: <xmx:jfYSa6Pdz7M0JxrPdwD7hfnHGuqu-Lc-KbO9xJFtMa9iXx75n1PzJw>
    <xmx:jfYSa9Ns4Mord6WvbBjL5MLu3aBbg6cgZVacxBzUTCF1jwZgKp6hPA>
    <xmx:jfYSa03bKFKsSYE1jYxe8ovDT1Mp2W8QyRz1NlJlPuX4NWKaEM5R7g>
    <xmx:jfYSa52elPmpudGFXNJAIT05cHHxY4EHx2vKDd4j7Z2ZgJRathgCbA>
    <xmx:jvYSa26gkx4puhsup9WakCR2VGxoYFYin317Zw_-wwuh54oLNNV2SBOk>
Feedback-ID: i934648bf:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 12:21:16 -0500 (EST)
Date: Fri, 4 Dec 2026 18:21:15 +0100
From: Sabrina Dubroca <sd@queasysnail.net>
To: Martin Belanger <martin.nvme.dev@gmail.com>
Cc: Chuck Lever <cel@kernel.org>, John Fastabend <john.fastabend@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	Hannes Reinecke <hare@kernel.org>,
	kernel-tls-handshake@lists.linux.dev,
	linux-nvme@lists.infradead.org,
	Alistair Francis <alistair.francis@wdc.com>,
	Martin Belanger <martin.belanger@dell.com>,
	Daniel Pereira <danielmaraboo@gmail.com>
Subject: Re: [PATCH net-next v6 0/6] tls: perform TLS 1.3 KeyUpdate in the
 kernel
Message-ID: <axL2iyuw7WxHz3Zp@krikkit>
References: <20261105-keyupdate-rfc-v6-0-99b695f9eb4f@gmail.com>
 <au5JP__7P_PzwDUe@krikkit>
 <7f9b7ab9-9728-42be-a5c1-9e8e62c23ab9@gmail.com>
 <aw6-EhjhIh5TuHIt@krikkit>
 <f198d112-d8b1-455c-932a-e191b441a2ec@gmail.com>
 <9afa5b2f-e3b4-42cc-9486-605547d8f0d9@app.fastmail.com>
 <2e7566b3-6b8e-40fa-99f3-033d7b276207@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <2e7566b3-6b8e-40fa-99f3-033d7b276207@gmail.com>

2026-12-02, 14:12:21 -0500, Martin Belanger wrote:
> Hi Chuck,
> 
> On 12/2/26 13:51, Chuck Lever wrote:
> > Do you have a long-term plan for KeyUpdate for hardware offload?
> 
> Not yet. Today the device path supports only TLS 1.2
> (tls_set_device_offload() rejects other versions), so a TLS 1.3
> socket always uses the software path. KeyUpdate in hardware needs TLS
> 1.3 offload first.

This is in (slow) progress, and includes KeyUpdate support, which is
quite complex:
https://lore.kernel.org/all/20260917224355.2288021-1-rjethwani@purestorage.com/

Since TLS offload is currently transparent to users, we want it to
also be transparent for 1.3.

If you have time, you could run some tests using those patches. Maybe
you'll hit some issues that haven't been seen yet.

-- 
Sabrina
