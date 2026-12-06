Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796554204;
	b=4DEIIwBLkLLVtrErm+q8Ds1xJsjyCTsBBH7EUCn9CNqlymDBf9WEQymbMR9r1BY4qxBI
	 QS3BrMvw1q75fe3j894Zp1TOKm8mKQUG54ktgGbUvircHd1mSq+Y9cHt7/yqC/SYke8ow
	 1s/OMfKd1ZN+kzBDN1qJJgaLF0FsEN6hMwkvPuyYyGWoDL6bfjRowuxwh372+LcK+KJCe
	 w9tpfyH67ITRyW9hfKsolnG1s0xBPQ7DJjjPD62JFJx2AZWhGvLDHlm1NEpoDnZRros11
	 B7AUC5+gSkw4MiWOCv2RDGAGihnkr1lQG3PV+gOs4jurgkvrEsYxwo0OrHauv7phWcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796554204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qRnFAIULOpbJGk0BAdTEwKouyMnGdQxPxf7znW/45oI=;
	b=Ipd1D9/YlB7x8F4BLjCREiahy06kqEFOCDPhFuyHEk1esl5h8ClKyIE6yk3z4gB0UCAj
	 JnnWbwyVbjbyr7ybbD4y5wBtKCYhGBrOTpUZEQAvu7Veh0VMgqK/Mcw84PYVJwmajoCXx
	 B7X9ePCO7c8HHIomJSCc+g2fxRZNwNXi1iMAXNJGFqJT+BCxEveQN04Icvk2zMY7VE+BZ
	 Lrp+2l74sAVsiAu6iopVhi1LXCZ1RVJeYkNyOZ8sI3yAWmjSk5c57KmPf+8C6wU3DHw4r
	 zaMfz7S7hjBNILCGiPAQYbwYHnDyoYU6MRtxroJpzSf41nTddVI4NnW81LQ08LBfvqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sWPX3ion;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91D0606A322
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 10:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C91D0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sWPX3ion
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso2419559e87.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 02:50:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796554202; cv=none;
        d=google.com; s=arc-20260327;
        b=WYl3NNlEVzmEXOwJTkv+UI1/A4Zt+FCrSY1kq16alE3ZPrXSrvSf8Uwfb8j2OH39F3
         HG9AmffxGnu+Xe0Bk6Rat1GK/wTZiHSDA3aLiVaBB9cKFw4g09G8tzOdyq/Ft8pvecCH
         6HaOEA+kD1VMLFV/YDN9hMcsQ1Nuiuu/OdG3oa6KkCqFsStB3DKAF8y5cuRaILJ3R6Kr
         nAytSvzcwPEGqx7kkZb/tzM1Aa3fELCrd8Kjrwgl8q9saWYnnbiCqhLBJ17MakuKWedg
         yJqiLFItY4ZKaidjJ0PHvJ6Y95CM1RQKKAAn+IgNDxsRV0dIsY9XCAU4iybX7W7vpAur
         nWFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=qRnFAIULOpbJGk0BAdTEwKouyMnGdQxPxf7znW/45oI=;
        fh=CTVpy1n8CqVO66GO7w4E4oSA6kfudfEiet1Qj/TVYnY=;
        b=HtsVTrepIOIoFX6b/eMd1TksE1N0wah+N7FbAQZZz696wIakgP+25hpIQ6PeSOL9nB
         6nN7VorY80/sDJZlpX8IOQE+7LpZWYMaMCr37OFyAVlDD8A5XXTNU/4s8h5yYGiSw6kF
         mOypHxzxjk3ykktSnUgvmdMq5NA9EHSMf5P6oIuf+rjqHicE/ng16fXmIIKBLdV57PfW
         a7/fsTcQ1L8yJ6qUztRXw1hLWKWYiChGW+o4xpufyfYeCtSedBpLBZVbeEvkFPFOv9VM
         pUKqX5uCaWo9Obl83oG7srDOluvozXn35LOn6ovkGJVQnlM8zfXuWwOQFVlfTPSmFc/q
         TtEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796554202; x=1797159002; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qRnFAIULOpbJGk0BAdTEwKouyMnGdQxPxf7znW/45oI=;
        b=sWPX3ionwngPQGe9Oz8gYID/Fue2M1c7TDuXrqIRTOB36oIhcL/MRHXL75aXnBcHUi
         fsXLb57nz8Xlpl6TLQ6E8ZhfycW0hd/Ifc9CHTs7bPYb8rEJfDlFgmQk0gabINCDMChO
         8RqPIrABtzNryHvQ34abpxnyouN+nInQ8vhknVZKKYFy61yWA/o/5ICQzjUDr4yvnDY9
         CAPk4ZxoXa1pT9119a3bu7EpBCObTqohe7dt5GlWDsS7WLxaJyFCBFmxI6qBwX6K0frh
         DOfO1JoZTl0zsSiJLHnih1qxQbsxf1snNKPb6Y+gaYcRKt1iWZNtaEhPW1olYYi6OsWd
         pUBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796554202; x=1797159002;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qRnFAIULOpbJGk0BAdTEwKouyMnGdQxPxf7znW/45oI=;
        b=UbU5g2QvunliASELS6pQt0uOXFE4+e3Z5BYtaDu3yroYG/cRiAnOVjKLMD4vaTv5gg
         BQpulv7qTqO2Nhn3LzpON7Ih/CkQ2Et9tkqDZyD89/WpXpMeQxZJdCr+F9qYqmJ/nGJw
         eDYtXWAom4QGUKDXfNF32qLgSr0nWrjmOOcOF4IHSlth06XO7iU7b/3/yBQ2uwMR438H
         lfyhvhiRpCgsbhPpGfrrmTUpBFl0mzCoL3sd0O4CTWvvpCXqriP2m7yWVbyU4cfChjBO
         Tk2dEl3U+N8CUCTL3spmAFqLONIufsC4bVEmrjrq8AUdEgJb3+gFFsU0zIgtlzHD/JWZ
         hVQA==
X-Forwarded-Encrypted: i=1; AL+hErEjfNgMnl57Dlk10quYBYT+daXJXXvOBC+0KrNNv7bCXvnNdxo1t/a1xV4wraGYufvSeJ1qYk8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrpxt1S5qxhmbTmIGGQuAUQQfxBT0GwHv2IBmN4uSIp9iMT6FN
	CPzG7RYwq2PxHGX6hBoyjBP5TuvfYTnDO88KNAiyW2waT936H8a9Srl2BORza/veYsbu+NvlJJC
	RPGfK+QqlN0dmmQ9e0ulnTuXVzyxaxNA=
X-Gm-Gg: AZFdTZc/IJ+OQChCs1ZTDl+wz9SjpuMWqAYTIQVKUeLdgAYP+OHzesBxwDCcIs+JzXF
	fue9RKdJOE+WNyyQ0IcuReJAL4uFpMpdQy7L5dpyMAmwnA/mwbkx4goGX3x8DRMup4MYzcgg9Xs
	bZ4MYCFeRRLSAoO0irx7yemA2am5qtQSBVQ6J1MBVArZM5U0cV2giVQfPzfcRuBhVQCayaPrj+o
	cLwOn7imCJsE+tK3R+eZJG1nKwrZIjeOuhf+9EHzFVek/mxLFMnrEf3HgojJndQvU3zcIRNkzNC
	RG7mNGj2tQ01JQ3ws1X/IYA7L5SVlarhEOu1ndTzcVcHJzpYuWghT0EGb0dJEwLWRgGuVmNDM8l
	Z+mPx3h4qNieAAIQAvglcdavu7LhoCQglCzvWcMz56jV03T1d6lZwYk8Zh4yzhpSpZ4UZo5fR+4
	0U3uCCILY4vgH68K4ECHCwGJ747z++/3JReGUX2rxdvMcduyvPwMoRsHNT7e6pehExThwUWorwB
	B/XJFz3sKkvrBXHcz/SQA==
X-Received: by 2002:a05:6512:619:b0:5c3:98ac:32a9 with SMTP id
 2adb3069b0e04-5c398ac33bbmr270860e87.0.1796554201752; Sun, 06 Dec 2026
 02:50:01 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:50:00 -0500
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:33:35 -0500
In-Reply-To: <179645308074.3146.1852550158044237615@kernel.org>
References: <20261204060651.488-3-luob87709@gmail.com> <179645308074.3146.1852550158044237615@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Sun, 6 Dec 2026 05:50:00 -0500
X-Gm-Features: Aa3M54qz8TYwtYCNRmdNmhI6hTDCFnb2GjGGNiqf8XAhgqEN_gLSHH3Jc3ueSK8
Message-ID: <CALa7h7G2=CmS=KnQGfN6cp3N7GcstpLx4s9L5LvdUvppikiAcg@mail.gmail.com>
Subject: Re: [PATCH net v2 2/2] nfc: rawsock: move nfc_deactivate_target() to rawsock_release()
To: netdev-bot+sashiko@kernel.org, luob87709@gmail.com
Cc: david@ixit.cz, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, oe-linux-nfc@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thank you for the thorough review.

All of the reported issues are legitimate and I will address them in v3:

1. In Patch 2/2 (Critical): moving nfc_deactivate_target() into
   rawsock_release() without waiting for an already-submitted in-flight
   nfc_data_exchange() opens a race with driver completion paths such as
   pn533_data_exchange_complete() on dev->resp_q. In v3, I will ensure
   deactivation only runs after any in-flight data exchange completes
   (and never synchronously from ndev->rx_wq).

2. In Patch 1/2 (Medium): setting sk->sk_err after
   __rawsock_write_queue_purge() can wake writers via sock_wfree() before
   sk_err is visible. I will set WRITE_ONCE(sk->sk_err, -err) before
   acquiring sk_write_queue.lock and keep sk_error_report() after
   unlocking.

3. I will also remove the inaccurate rawsock_release() mention from the
   race 2 description, update the second Fixes tag to 23b7869c0fd0, and
   fix the From:/Signed-off-by: author metadata in v3.

4. Regarding the pre-existing lockless dev/state race in rawsock_sendmsg(),
   I will address it in a separate follow-up patch so this series stays
   focused on the teardown fixes.

pw-bot: cr
