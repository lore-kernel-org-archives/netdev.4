Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409301;
	b=EXIJsmjWNG2aG2Ff2xdas+kcwpsEksZGw4YscI9Vg+KFVXeanmTSF9q9K7qNXjBSpskj
	 aG4hA7IJ6DZyLGygfPmjOcNSWhslZofZXbdMqtGOxR330BbWvcw39T0HG/Cz22tg6cVm4
	 RspFXwUi9Pmu/ct7jjgtUhRriONrOZzwtjngrqcvuVVk4SWytXi4mbKsrjucnIaKaIPI4
	 dUUYleAtLRWALq4hIhyn7PJJLs1djQXxQ9jL25xoNFN0BvgnbtUvcQWRyzOh5DF/NDVYr
	 zRb2ACyKniUeEpf3Enfb1qG0LtXjupwv8w3Ey86dOUYzANZkfaTDF8PJMeUweThMwsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409301;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xVcRJf+8Ua2pTqZ5wgu0ZajmYc1CPiNH+VLK0E8zoM8=;
	b=P6OKK2D+qI2gct2K3UZtYFJLihVwmOsAsG/jjYx2e1mpflO04aNZABWyryuNXmvZE9Nu
	 ba3kxVlgTDMH5NacsTsnvditmFxKNNL+gyXYMak2U6+PF+CcnD3n8IaJmnLR7eEh9scCt
	 OAQUJXrwM5jsgfVsZJDMehiozZ1foqBy9oM1lOWVObKm/8FsJSxM72owQ6JOOvGDKIDdQ
	 kCPqaSi1e11JAqez3uuxkj3Y3d1g6e1iE8Qmnd07NLq/IhLTBqbmyT0zAIgOxsA88uuv2
	 RDwBcq10uS1Y1CZCTfBsvD39wf7dAOKjZlJjkcOD5Wcs0Bvk5m0mMuFGoXmlRHpW+yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Q6LvET8w;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ASUvQxt4;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16EF0606A31F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 08:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16EF0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Q6LvET8w;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ASUvQxt4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797409299;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xVcRJf+8Ua2pTqZ5wgu0ZajmYc1CPiNH+VLK0E8zoM8=;
	b=Q6LvET8wVa74XwwWWMjU3O2O5B+3ttYygAFM3EfB+0ue2NF/6wdaVZswvYCZHKhdNuR46c
	RdaVTc1Ht1aq6G2bdcqXyJxZh5aXF9CgT0/qGqxBhTqm25P3K736dV/CvNNl/fJ3z6FTYD
	jBEtaT2Us9hTyeQBE0pSUkBW88J5mMs=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-386-LHxYB4skPma26Z7g10rbPQ-1; Wed, 16 Dec 2026 08:21:38 +0000
X-MC-Unique: LHxYB4skPma26Z7g10rbPQ-1
X-Mimecast-MFC-AGG-ID: LHxYB4skPma26Z7g10rbPQ_1797409297
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4e8c2910d1cso1071734f8f.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 00:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797409297; x=1798014097; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xVcRJf+8Ua2pTqZ5wgu0ZajmYc1CPiNH+VLK0E8zoM8=;
        b=ASUvQxt47xuUKLqIXEMtlfkd8vsqu2N1TK+s6bV6aKXPEx0DLOKbEOkn1QKoXqSHtx
         i9arJ2EW02K7y8hmFpxgiPVMVbv62NJcgqSG1grMNRr/S3WblTTwHvfhpxijOtS4RRMs
         iJhbzQFKU/4Us/vxxWuKRTU7pYJSihfhHHZwpzkdNHSyAejiwDNEWu6D3eRdy2H+frgN
         BO+b+RYG8Z5OScaual4N2NLlkqeC98sPU0p/tnlYiF48hq/UOkMy2J4TCD6IXR3eZe+4
         b6oH8tsRwNJARR7BYRyuwXKtmFVUwyrIYBJqFQEF9+noHeaDwuIqSunop7VJ2ygF0UDa
         vBow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409297; x=1798014097;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xVcRJf+8Ua2pTqZ5wgu0ZajmYc1CPiNH+VLK0E8zoM8=;
        b=qCO96uAnqm6yGLK7f0FzQCs6lDmCz7p7UnBr8+JxCJGr0GvGvLWJSBwPX8ys3Rcx+I
         nUeRQrxjPVzdHNn8YoBBO9bWSYb00unZS8gZvoeyX2RHVrq2FPiQegTNGbEQ4g+AMF51
         I3z6ViDYJGEU6bKSlFLzRaoo4raRP4yQi4tmYyLTt7TIMue5ww+UOfnKfCdQ847Tqrp2
         BuDLFnMGun8J81fxAzbF7CxKFGl5sZXpKHeN9gE9i09J+nD9wpMu2QhLJd6H0SwqklbI
         zgtsHvnlhg2D6kRbRVTiG1QqXHgcr4AN/GAQAej6l9DV0FbJfWO5KUWF80UgtWWRbYYL
         RwIg==
X-Forwarded-Encrypted: i=1; AL+hErFKOqMEN7/4BpwqWIm+2f53yILgsW66jaWTPte/co7Z5WH5DEcJuy7pvGg5DTgMolmf9FFTJcs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbeIjjPQbgV54/GDnjfkdd5kOfFU948f9oegDmStnYi2XIBQEV
	Xsmkw7pqFkg43UKW5M19ccjAK8gc0zV8Ao8Xrs0HVvjMJrqla5liUFJXq8XjdPmrlQToEcrBMgm
	BgpUddkZe1elsZ7Vylz/zi+XIiGAnCL3vSijDzpx9YDL4qzmFr4BdIkKRhQ==
X-Gm-Gg: AZFdTZc6/SmMPyViMGHcevZclV8K18ndNA1Nq86mRt33K/tPYlGoaTWo+BqhYRtm2m7
	DhVzkwa55iQq4+qJxQ1mquS/0zQi/Zm7fUaAnvyr3QDzPvJwADjKLLUjPQZiHtDmH99lckdapYX
	3AnDZfNSa9HbIcvcIeIzQWliUx9YM8eZnHkLL9BltBRqOd3COhw6lkh1iQ2duwlF1xJqrL8qFZ7
	saca6Gh5HFCYaJZSCVrjYiIM+DGVu+iQHpVXbKpvHOLwmU3ukC0iY5vGlKYLB0K3t3RiMRuOFgU
	ZH5QUiw0U3lHfsazND76+VjQ15Cpd+zW+MBfe9ocfByRtfqFjtqGBdIP70mGYgH/uMEdtElEp2R
	pTPE8okYnbU7Xvp0Iq8aWevR/Bqb0O/I1lxxk8IixM80XyyYXbLhi/n1VZJ5+dQ==
X-Received: by 2002:a05:6000:1888:b0:4a7:35af:c83c with SMTP id ffacd0b85a97d-4ea7fc2c5a8mr2312625f8f.43.1797409297041;
        Wed, 16 Dec 2026 00:21:37 -0800 (PST)
X-Received: by 2002:a05:6000:1888:b0:4a7:35af:c83c with SMTP id ffacd0b85a97d-4ea7fc2c5a8mr2312578f8f.43.1797409296546;
        Wed, 16 Dec 2026 00:21:36 -0800 (PST)
Received: from sgarzare-redhat ([94.32.41.25])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c6f2sm3899393f8f.27.2026.12.16.00.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:21:36 -0800 (PST)
Date: Wed, 16 Dec 2026 09:21:29 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Michal Luczaj <mhal@rbox.co>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Shuah Khan <shuah@kernel.org>, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 4/4] selftests/vsock: extend loopback tests with
 SEQPACKET
Message-ID: <ayJJpnvh_J6aNBVl@sgarzare-redhat>
References: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
 <20261215-vsock-ns-loopback-seqpack-v1-4-c9a98e4aeb34@rbox.co>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261215-vsock-ns-loopback-seqpack-v1-4-c9a98e4aeb34@rbox.co>

On Tue, Dec 15, 2026 at 04:58:51PM +0100, Michal Luczaj wrote:
>Test both SOCK_STREAM and _SEQPACKET.
>
>Signed-off-by: Michal Luczaj <mhal@rbox.co>
>---
> tools/testing/selftests/vsock/vmtest.sh | 7 +++++--
> 1 file changed, 5 insertions(+), 2 deletions(-)
>
>diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
>index efa36f56d8ca..761751fd8413 100755
>--- a/tools/testing/selftests/vsock/vmtest.sh
>+++ b/tools/testing/selftests/vsock/vmtest.sh
>@@ -1151,16 +1151,19 @@ __test_loopback_two_netns_sotype() {
>
> __test_loopback_two_netns() {
> 	local -r SOCK_STREAM=1
>+	local -r SOCK_SEQPACKET=5
> 	local exp_rc=$1
>-	local rc0
>+	local rc0 rc1
>
> 	init_namespaces
> 	shift
>
> 	__test_loopback_two_netns_sotype "$@" "$SOCK_STREAM"
> 	rc0=$?
>+	__test_loopback_two_netns_sotype "$@" "$SOCK_SEQPACKET"
>+	rc1=$?

 From LLM reviewing:

- M1 (vmtest.sh:1091,1112-1115): The SEQPACKET run binds port 12345 
   right after the STREAM run. Two things make that racy:
   - The old listener may still be alive. terminate_pids() only sends 
     SIGTERM and never waits. The vsock bind table doesn't separate 
     socket types (__vsock_find_bound_socket_net()), so the SEQPACKET 
     listener can fail with EADDRINUSE.
   - The wait for the listener doesn't notice. host_wait_for_listener 
     checks ss | grep ":12345 ", which also matches the dying STREAM 
     listener.
   - Effect: In the *_fails tests the STREAM listener never accepts a 
     connection, so it is always still alive when it gets SIGTERM. There 
     the race produces the "expected" rc1=1, so the SEQPACKET check can 
     pass without testing anything. In the *_ok tests the same race makes 
     results flaky.


@Bobby, @Michal Should we wait for terminations in terminate_pids() ?

That said, this should be a followup, so:

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

