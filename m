Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796160477;
	b=k9tWNcPBimaA4SntSc3PIQyKeTBRy0YFGRiB4wfIGT853Ku31CHHvxIpYxc9WSFd4yWt
	 iFVAekb1pnhx/jnWQ8ChC6NJKqSAQ96K6JJ82P8d+2HfAEb6AoAuA0OqxOwLMlTTAJvDM
	 JBSYe57UkZ93D8O/XcaEtgZsT86wmsI1yhfGSZHyh1UMHwvYUtAJYK8vi1AKixzGenRZ/
	 sx57rNWjqdmD2JRq+9ztNByG00SMW+7Cf0uYfFaZOnJoeR+b0fhJinW39ikZT/k05OBDc
	 PYOH0BacvBLBDGf1SSZqPI2slIlpe/m17pWbo1221y59Vi7ZWvGu3mh1OFKdRbTsaOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bN3rEzkb9DTJW/qzlwcI0LaAxhoChSGnGzmsSonYbWw=;
	b=HYlXUyRYO0SXKmHHHkPALwLCKJuH03yJRQF95rHt1DT1n5JGwsE2gl6Da4teCRWnRLlG
	 Mr19NWh4cLXn4mSMja5WhVGx0gdavVFINBelubXIbuxhqG2qG/CTVriZ/Pps1QUlBGPoy
	 AOT9OJ+fzGisD9BE8aTKUPwaiitQWXjh3xHCZn48DsBjXukwhHaCcKh7SOJ2zyU9skqI3
	 3X2A6CCU3WX0FkBshPFI0GYvP4dbnqdP8YkX+Lw+5Efr5feWyhLHeimizOF4HTsWLy9LC
	 YEPXvgw3Rhi4EV22PVk6xO/EetXvmRF/KHCIgZ9aWizUbL8ZZYW+hWWCklYOKlXD/ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bJX76FR4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD36606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 21:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FD36606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bJX76FR4
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8a05b210703so5775455b3a.0
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 13:27:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796160477; cv=none;
        d=google.com; s=arc-20260327;
        b=hVV8oCEYOlcOaeHsZHrBblIGyJmynqqI0mcW01ET7ivCL7GrSWoQZVE2zmp/PPzPH+
         k56xry42k1rz83lVwfFCSoh0n1c4LnbLVMdGJ76z+WY94ssxJz0ofn+AzjDhLFIlHDc2
         ZCwrzdHDfGRH/868FxnLDJ4sCJ/Ni50ejYwOjwb37uprzDYMwURiz43guJlM4S22P03T
         vQGYV/+RjflIHN/Ia8Sk1Ft+UVj3tnPxWWWRFONsV4s9Ephd+E1AEUHcrOBs6beaf118
         GTCq9eorPwUOP1dBFauCawSJKJJbSSoLNVTwKFWbl3NsD9U3wiPOcLBY0EUtqlbhMG8G
         pcwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bN3rEzkb9DTJW/qzlwcI0LaAxhoChSGnGzmsSonYbWw=;
        fh=Cf44tOTYR2DOq8IFFw+f2VUcY+0R2QUOgyFOaWVRRsw=;
        b=LpN0ju3wfSkDYwQ+25T60wkZVglM+yWq2+yPzVI3MMiDgSGsFfagYtCagna94L2Tuc
         A+J0kiEce5+MZrF1moo9wrKwVa0hURKFHqqx2dCo0mU9deTCzN/QxjKcBP9+AIbA38AA
         AcfEk/n8YfOHWmZ9Er2cLBZSb8ztICk+p4xD6oYy40CXzS46TPrguvY37YYTC2Hv1Jox
         AqZ4N55LdiWMAcWgmwWfeI/7KO40lvYCw5/gMMHavc2OfwIIhMSHYbOA2tWTZbrw1+9c
         06qpbHMUanxBe0OGTEFSlykEyjpLWMRqNPvrwOj10GY7AJdHGwtyvXekofu2LC+6oMoX
         umZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160477; x=1796765277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bN3rEzkb9DTJW/qzlwcI0LaAxhoChSGnGzmsSonYbWw=;
        b=bJX76FR4NJo1eL6k2gkg4C9X6v0eNgpkJiQjuHTY/Zvyoh4cCBK5UDaipZavMqxULN
         6KxFhln/xd/B87uTXPCKKRBoXeTHnOKgnSXokWU/PFRJ+dQ1GINv9NQg1W+NTJo8LvWb
         Z06LHg/vf8qrtZwSi7zXiClEPZbIUkw1Jt1dRSoTBfYyLHY2ynbbBENhvihWBvYEzLau
         tvl8ismI8nHgWWJry4d309KJMWWcyAvokciA9gG4aBp138g8YPll/xNuYIfR1kJhc2I3
         uY5Xv0oghp7wEjBh1gdqU7m/Xcym+4J/qnO1oIcOgvQeLdqTe3GjY5mbv9teznXEuAWp
         Bmcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160477; x=1796765277;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bN3rEzkb9DTJW/qzlwcI0LaAxhoChSGnGzmsSonYbWw=;
        b=myvIH8keA+IdBYyU4XOfgxXAyU4SnCh0w/DRa0lB7Zbl6fuAMgXF57u/tIMlyZfpIh
         aRHD6lfZdhWFo/8A8WFdcp+Bnhea/RH8i8PHvo/qqs1AqfZakwWTYxxQ/PR6dzVQyf/r
         MQSPL9nM1TuXQXsvR+xJ8z2Vtq0lcRLfhikzZ54rRf9raLxTi+6Sm9y37/c5aYXoFYF6
         klEll3EMzBd4PoXrMnk7+rlowLGXZUBGrz8NxNyuWbG6WKm2/d3MVzrSbQA7onzmx467
         nsMxOHXvulsjNwfovZ/a3SVLZu52tgXMUmGxtXeZ4ymCfu9UqEndeGOnBSJSYkuqfTCu
         ZWMg==
X-Forwarded-Encrypted: i=1; AL+hErFFnJL+eJ0iOS5OQjWdaFH7avhLO1k2PQxVNMSB3N3b5gdI4g9+2TK/Lv0zk7nMXvX6fbpqpSA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pz03zOpKGQtDEFvneiGgMr/hX9Qwz/fW3bcpQJ2AkRmr76El+
	HzwNeEC5JtmseDuNDUznkrToAEzsy2FQXXUSLh7MDRUt8YzjAWgUx5qnRTt3LGO2p1yQA3s3Fmh
	theuDXZgEywTTgFlJZQs6tJUD2aGpihw=
X-Gm-Gg: AZFdTZcGKCmi20wCTzUfwq/Y8b5jaMzdM+XW6a7/fP/IgAxDbRE6Z7aGDuF8aXPblFq
	/AcG5kBK/RIybfIa/o4tOX3nH5vtfhbPm1CPuZxr2gEWdkvAuupJSMDUYpQaW8lbPjumKZiIR2L
	VfLuJOaB8vWJ6D82UTthmY+K/8sHm/K+xp5Q/vosXZv7h9XnUOOYp1VRDUkHuN+55i7vJuiEAgq
	rkxd8T2Nq/ris8HDLd80yWlehSHLdoNKyl/TR165ILfk18Njgr0gADad8W/SvXAM9VWXt1FZSG3
	D/dpaa20mFymHF7fBwxC662a4JmvQymxjbHa7n56pXMJRCtWxjQEASezjdeerLRrnwsTmk6qxF5
	HC9Mzg4JrVfHtesoMOQj86XkdRcsn3p+36uDYuCLj6+vhnkwanXtjT28k0xl6620ZMHNO4VDWOU
	5k0rOgBdEKOAloPEltFRoo8s/MySi1nBH+djA=
X-Received: by 2002:a05:6a00:b43:b0:878:38af:1970 with SMTP id
 d2e1a72fcca58-8c87dce532cmr38173401b3a.60.1796160476748; Tue, 01 Dec 2026
 13:27:56 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <610167b27c7b303afe9650a950161becf890b48f.1796103100.git.jamie.bainbridge@gmail.com>
In-Reply-To: <610167b27c7b303afe9650a950161becf890b48f.1796103100.git.jamie.bainbridge@gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Tue, 1 Dec 2026 16:27:44 -0500
X-Gm-Features: Aa3M54qNCgAf3bXpjoEKvHEwAcaUdkfFZwDfErlLKevqjmEuFW3oLGvjjR0ONRc
Message-ID: <CADvbK_d9ZcdX-3ZNMBRynG0FC0LLPJceXGSfYv0+TtGcGs16aA@mail.gmail.com>
Subject: Re: [PATCH net-next] sctp: improve memory allocation patterns
To: Jamie Bainbridge <jamie.bainbridge@gmail.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:42=E2=80=AFAM Jamie Bainbridge
<jamie.bainbridge@gmail.com> wrote:
>
> Much of SCTP was written before helpers such as kmalloc_flex() for
> safely allocating structs with Flexible Array Members.
>
> There are also some instances of allocating an object using the object's
> literal type as the size, rather than dereferencing the object type.
>
> Use modern alloc wrappers and dereference types where appropriate.
>
> Annotate sctp_auth_bytes.data[] with __counted_by() to enable checking.
>
> Use a macro instead of magic number in endpoint hashtable creation.
> Only set the global hashsize if allocating the hashtable succeeded.
>
> Tested under KASAN with tests confirmed by gcov to exercise this code.
>
> Signed-off-by: Jamie Bainbridge <jamie.bainbridge@gmail.com>

Acked-by: Xin Long <lucien.xin@gmail.com>
