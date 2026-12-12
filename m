Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041623;
	b=zTPE6mrVSHneBqkx/LbAhbxRUcvZUTJsr4IKUo2yckXs+U1jesPRcIn7uDfr8knL9pfa
	 hh674CSvTl0nUk+VomU6IjmfIpjwbyMbKT8gBMaj4hdV1JXO8Ida8HVw/xLNVOcen89pL
	 Ei/jtj/u4z5kaXF/gfciNMMS0qpzP3+/eS9ssbiO2ylK0ivAqDQz5mlsG8AgartDthtHu
	 FEcJ15Pc7e/zU49auJtx46Ty60Rd7xtO3KQ0Fo5HKk5OXjA3B4PW7ymIm+n0d2sVmh656
	 Cmihk9lpXx8wiRKFWR0e674utUfpq1a4D6jvOcIQTadD3fBgrhD667Hs5f45f3nlC0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=EyR2BNG5YXmW8jNsFw+0zxj63ds8jHAnlJnt3w7WHl8=;
	b=cFiYJnMzFWe6A8/G+G0pfZ139Q6mxfsN59FQII5uCGK8+6q09W9Md9rIorBNmEKbPJ5g
	 rFmlST6xo+JcuEavwXdPcFUNmESjm1jPbZBRNiskL+NObw/rknpKdLRxlw8sb+BjtxbLq
	 fk9Qz6mAH0O98a+glTWuzkJ9u9xSBwcd6JTbI2AXzAtRIZzEs9gcUBR0z0MINX+69Q5kj
	 BNG+63RV567Jx7ll09PhqpYP++c646xmKA2O6im3/EzH0YD96mTJRS/5m++x7bTWaofKc
	 b3cPny7KHAfLOR4QLvZ+UN/mhn44lxgs9l0oY/nWE5xdkoDu4M1xdkqnnVXSUjEM5Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADHFqsnm;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8234606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 02:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8234606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADHFqsnm
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce12248de51so655756a12.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 18:13:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797041622; x=1797646422; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EyR2BNG5YXmW8jNsFw+0zxj63ds8jHAnlJnt3w7WHl8=;
        b=ADHFqsnmRignFkVd99Gz45p+fIzCfCBQGxo6Yev9psxrz7TdTU29D45YOxYNJk/DWV
         ixDjKjuekqr1+1OthnX2y76dWE3eMHgs7ksc6VfXVbgm0MXUv2i+/IUxiLlJ07BC7nEp
         GfGAeZuWUSB8vdaFbuZ+7ATpR4eY83xclVteUfnofMFIJ+fNJJ/vmc5yoFaPIHyAvlYg
         pFpo5ic+/4YzHRKP2cGRHr/RJ43QsoyKgwpQsUl7zJzbgWjmGH8hzO1/E3cwgLMVKdpW
         zXb2LnCSme16O0Uc6hkd7e+QSSUdSl/q46dnk9D/dgQgEMRKa1CaL9oCrn0i6TIgwz1+
         u8iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797041622; x=1797646422;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EyR2BNG5YXmW8jNsFw+0zxj63ds8jHAnlJnt3w7WHl8=;
        b=amO852Ek4H0enqi6BD8mt14vzti0wzgSJp4J0a5rhlv4OjzwVje6LTTnv9WvAGaXeD
         TaYOoFLwp3xYkEIdgrYVsVamIuCbwR2qFXPeHhH6smdvXZZY94O+8GY1fBvULRc0g9CJ
         yxeIavPNwICzwjNCOyf28gvn5hzckFV7M10I6VUWAJzxMnB+YEtv7Y4hrylcviGp7HQ8
         XmcWp50yIIM0XfginIDb558W0EYv8BXH3UCL2zt8QVfsf3stQmF/tYxyW5aoXhtytJEn
         Wp+sJkQjriK4vGzTOMMsrmXTh9SaDJds5dkSfeersPGtzQD4bAOI+PN9LOhD+iMTBcWz
         yOqg==
X-Forwarded-Encrypted: i=1; AL+hErHGjjGgHmP0bl6iCI4PikkGQEE9lFMeOyguhOAIq9tfP/kaOUx5LNttGAmimXR1U4dTGIQYBrU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyNOnw05g27/9qQsg3dktpUg9y/tViUcxIGOkzi3iu5eCRx2FL
	Vx1s4jbEJ+7CsGgX4cROR2NPF5QesMy8f7+EUjbmE7AjS+F2zLwH+cg9
X-Gm-Gg: AZFdTZfHA2VxkYewQ1gfUANIxtRCEIzVPI0NPU9r7iNntLoW1JhZC8Nym6DmY4KWZ/c
	lPrsNFtJuCNU0ZCyQV+TpgBMlXgRnRd8uzwNnHX/Df5gDsG0vxu8rMfa3arkocy7AIj9N57FhR2
	+rGVKFf4VwWxaSV9a5KvGp2D03m1EXyDIqmWobRintWRlG+8GWP3YaQuDuVYWgbrqw2nfmihQJM
	k8s+tx6gv9B4RPW2yH8zvSB4BvQxidu6BT16ykOuAEt+yAGss8EwjvUBEXP9NrCviBKATSnJMq+
	ItN0mPcF0muKs8irZwQN0V7LzG5RmFmKfaje5CaCNFHvIaxLSBaGR7M8uROVVvbL9Dtl1Vjf75l
	wxSSHtKWDoUnfYGXa2oOU6ZWXOoQk0eAIVRibSao/gu/vbLymwGmKpwRvbCamAnUS/jFqsc4z9y
	LeT+PoWiGF7O0jOgqcCic9HxoD5IYJ3IYeKsqmpBacECeL6WPzNBgrSjtXEdlx4asSYJb3bCT9p
	WN+kfBzML3UJgjdBEmQd/4rg9xd+/B9OcXPVnT9KPtXmnszAb0Ds31hSAalv1heP4TbJ6ScbZz3
	Z53eISs7fVgs3kKdsfE0w2Zik/bH9bjJo9Kir7KBnamTwySh0pxZvB6VjNrezSjD+F9db/kLNky
	cFMZlsP1A9BIFftg+e4GN+J85JjW+MvlNO3tVy/xFb+rrjQwvqf+GvIU=
X-Received: by 2002:a17:90b:2e47:b0:3b3:b621:4026 with SMTP id 98e67ed59e1d1-3b8ba01bebemr3143081a91.0.1797041621989;
        Fri, 11 Dec 2026 18:13:41 -0800 (PST)
Received: from localhost ([153.61.198.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf504783sm5997678a91.13.2026.12.11.18.13.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 18:13:41 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 02:13:41 +0000
Message-Id: <DNIE37UTIXRU.2AZ8VFTA3M6F9@gmail.com>
Cc: "Alice Mikityanska" <alice.kernel@fastmail.im>, <bpf@vger.kernel.org>,
 "Tariq Toukan" <tariqt@nvidia.com>, "Gal Pressman" <gal@nvidia.com>,
 <dtatulea@nvidia.com>, <noren@nvidia.com>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <torvalds@linux-foundation.org>, <gregkh@linuxfoundation.org>, "Jakub
 Kicinski" <kuba@kernel.org>, <bhelgaas@google.com>, <robin.murphy@arm.com>,
 "Saeed Mahameed" <saeedm@nvidia.com>, <leonro@nvidia.com>, "Mark Bloch"
 <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 11/12] net: bpf_nic: mlx5: Add the queues
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrew Lunn" <andrew@lunn.ch>
In-Reply-To: <36dd9228-a594-4f16-b5a3-486e84bcedfb@lunn.ch>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <20261207205900.4033348-12-alexei.starovoitov@gmail.com> <79f32e58-fcd2-4374-bda0-57f0df14c261@app.fastmail.com> <DNFV7JXCPQX2.IE0R6Y7R9XJ8@gmail.com> <36dd9228-a594-4f16-b5a3-486e84bcedfb@lunn.ch>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 11, 2026 at 04:08 PM Andrew Lunn <andrew@lunn.ch> wrote:
>> things working. I recall few debates from the past where some
>> people argued strongly that it's impossible or very hard to do
>
> If it is hard to do, why do most new drivers actually do it correctly?

It's not hard to write. It's hard to test when code runs only when
an allocation fails.
I don't recall drivers adopting fail_malloc hooks.

> I don't see why a BPF NIC should be any different.

The recovery after ENOMEM is easy.
It's hard for the other failures. Like when the kernel cancels a bpf_nic op that
faults in the arena or spins for too long. The driver cannot unwind, and the state
of the card is unknown.
Such scenario doesn't exist in normal NIC, since fault there is a kernel crash,
but bpf_nic has to deal with it in a safer way,
so it resets the card and starts the driver again with old config.
There is no analogy to that in a traditional NIC.

