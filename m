Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798442640;
	b=S4eC4IM2sCoYRDWhu0TmyQ+QwSDxF9v3TlAHAGSuqhK2eyceEeKC5ghoWyKZe6577Hz8
	 i99hunVy63kDxqeifuUmEguZe7up/ddCQkZBui76TbLuHfERepvf2IhTaZXPacjxhpeDI
	 6A+g6U5E6EzgRY2v5LhuOIi0bRpBE1walbEkdzuzzlV6SWxtyN8tmavexfuPRJWqyAUcF
	 wk5iL++i3lDEqsbQ/QhMya9AsomT/BQUjK0Otlmysw+xe+2XZqm0WdpTjDiSbQVKaFZ4v
	 dGhGDSVV/bHF8f1ihvbPc0jGgFGieyWj2p4DLuBxXIH/uVVX3i1rK+Yr+Y+JWmUVkxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=AmRJsBB3ScMQfUFgFnmLtmp3JKzwgwYFZxazdpQVKnU=;
	b=ZsuCFKydW4D0ptsQQS7X+bcMf+xs4WBSXgbtHJlV+OAR6B3yTTR/ERF4bac2+KH8Gv1c
	 TlzgCVJstYLLfEREjHbQb87HXIV5ACsqbLsWJR3pVBir+jdZ9nAbxJNIzh3ujkb15OPGQ
	 9H+2QYRKdPuTCsWcFTcqGX11DcyfFXXgU5AQS1fin3SDNtVJM8XdvpvwgjDyhKKvEyzV7
	 qPTAF0WafV2/np2+VRiXcMD57nMcxqbLMLYgmJVFL2dsuFrF4oSbc/AQSbdS0CCewM64G
	 ut3I2P0kpM2HDt+t6j+ZZ4bRF4zcJF0LwnS8+wx567JMZlOidqpXDGx14umkXBQ93UQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zqX+KOxY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 054C4606A682
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 07:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 054C4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zqX+KOxY
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b8f6f6b224so43609447b3.1
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 23:23:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798442639; cv=none;
        d=google.com; s=arc-20260327;
        b=cN0mncd52Q+maxyZpL8iOP+iVV+q/SBmb0vJmdjsXIWBS3BHj4TKPqF7ySgIEqQZvf
         RRQPppoqShOs9oGt3cKt8ZfUxOgqIwU6m//8MXPOh9XWtwijRYcYtnTNcQc5r6yb5zRn
         hr2gMAzN5+/1cYQ554AVLOtkh2uUCN5h8pzN6zg2qrA4KBTskD5ZlLeosIp3HqvAh4oj
         Afn/aFcL2IKBf6Z3moEb2f2G3mNxlsSKHJ0jn1nx4dhwxIiDosGAygxGyTOx9WiWNXXN
         rFFVjTzf+vtV+aOxH8U13bYkwYwATO1tRWSW+yudhNJY2yu6BT0Cmt7Qrbz7ZXu3jKNd
         H3Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=AmRJsBB3ScMQfUFgFnmLtmp3JKzwgwYFZxazdpQVKnU=;
        fh=C3RjX26cY6sdQnm6m0anv5YvWVQVYNGHYmYTmL1icTQ=;
        b=GfxEo4sA2YJ6GjVhXIsQHJVA01M6c1IlgBalXlOfvZd3EO1QvIrPNPMBqHoPz040TJ
         fJndc4qIvRvMNorFZw1z1URzF88zQuynl5WiU4q02KgSB0RlYdXI8kYGdR31YtIceJdV
         aLF+tgyXTKYZBLu+rHHUhIVvFWefkg+Doqr/Ryz9A4loRK682Ahyofi1WqnigH3MrYwd
         VG/L3Et0KEC/saRy6pPs3G4hwvw34os5oUjqJzyFV2X+kP4AHhkRjDqu/ulR6Zkn0mjo
         d9idgliZIgfwu5VR6FSI4oHi0aY88LWltMlF8QxL0kWj/q7bALT3FS6NgnKuS1MozgPM
         iuGA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798442639; x=1799047439; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AmRJsBB3ScMQfUFgFnmLtmp3JKzwgwYFZxazdpQVKnU=;
        b=zqX+KOxYc7FBG9yZQmT6mikkPPXKzwcZ9BWWGR+mgUSII04Gq93L0n76rTTZGfDyLY
         Lnatvo8s0zf+gUAgCYvTzo/5isURXlLJ2BDDW+OJZSgi6bA50xFsHkaxbm34aVQxDm6R
         RTO7dtzFWcIOvfW+fCs8fdYn+sfwamiKf3YrgjWL6ZKwjarnZLNx534Nwcqg6bQguxrI
         7F7kdhu7DPdr5/kUig4F+PsYvKsdMI3MTHOkuKr1eyVk3D6CFWFxLGsxotOvkar6SAKU
         UiQ+QCXZ5t3ntGbpDzjAysC6mYa+BhvJEpUiCKK1UzyRqcKmPQPMUwch2Ts7eZeNxGGJ
         s5Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798442639; x=1799047439;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AmRJsBB3ScMQfUFgFnmLtmp3JKzwgwYFZxazdpQVKnU=;
        b=knrADfwNE1G145Y2abURsnpDzNytYyyM2v0qDn4hZdT1PCy69mvLkzkSM5rNEAYKbt
         3jvJ4XZ0KVvblpS6akp+v040ytTjSiOan73B683m+hR8r4Q59TpaFkp8RaP15aspz4wL
         8jN/QdPV71zwX2icyHn68uWApSwMnHyq3xQntN43jLMAcNBmUcsgmRErmtvUy28fn7vk
         3bHMFeLgrbqkxa3hL3sdirHArbN5NRn2zeyVWBTVYU/VdfZk1Gs0rm9WZXGteGdJzKUn
         DD/g9opzvpT8/VZGL40RFGdn4Ax2drc6/C/+/RSghsomfnm1GCzljva/gsuY0H6IWtH0
         4vzw==
X-Gm-Message-State: AB4q+uFFotPcIgw12qow1N5MLsqscUcfCHGqJVJ3yy99WqdvZtkOBrik
	yhhrvd04wMlX2krsmV9n7rhyzK6MnTtt98EIZqwSnpMQqKStFD9fQKsz9TYAjpowaMsX/HVw94v
	ntl70FG+D6w9Xvd9gu5rqNJg6jWV4A6M=
X-Gm-Gg: AZFdTZeqbDSptDdKq60+UD9nSLXN7Iu2VDD+25hZi8a8REBMQc5Js5gWZrbj4jvMkuU
	dGDH3+2UTmTL/T0cf7Oq+PHA7ByN2gqkX7R+8lw5IG78E30cwLn0WLSKM7OK+iDWd8tS8cxkNRe
	kIao2EjkMFQbSerUybzk4+x7jtmuVtyLkdgSxAOkhYKvjF0KG10EyUiDd4bWcnYZVeTpO4hMp8/
	RAfS8XhKE5iaNeXpcOZnhzy/8/WyA34FpdwYSCLyAnVOTYTFoRuHHC/paQ4sP6KVlvnoUiobZLa
	DAYC5LYXeDVz9ylZGf7EXg3z/AEb6LNKrOM0DEhLYIfnoTclg9KcnQJszbPTrsc8FhFT8Tdbbdv
	Y172Indw5QjE5YsEF6uTdpGqWWMRL50xqrd6NYGhdZqKExikTCKkYtxkYRcfo4eH6pL9oi1DwpY
	qfRlxor7uCu2EV6qbffF2bUI4omw+87cyiQzOaZzhPgoJJn4LyzoCx+aUmrOr7jlgppwZ+97pzr
	ODWfTheADQV8HKtPVR/uiIwwmSMjI7gqsZn
X-Received: by 2002:a05:690c:34c9:b0:8b9:3adb:77f4 with SMTP id
 00721157ae682-8b93adb8a14mr29395877b3.37.1798442638807; Sun, 27 Dec 2026
 23:23:58 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225073156.968-1-goodmandqp@gmail.com> <azG8OiL4ZLm4ZtL3@fedora>
In-Reply-To: <azG8OiL4ZLm4ZtL3@fedora>
From: qipeng ding <goodmandqp@gmail.com>
Date: Mon, 28 Dec 2026 15:23:47 +0800
X-Gm-Features: Aa3M54oVjlfC2xv_k-pecCLfHeY7CQH9uiYhy7XXfy53NfOfBbN2jeRs9G1uTcQ
Message-ID: <CABgadCtE=e8zyBrmR+kPamX=6h4eguf+dVCmm+qPBKrTJhTobA@mail.gmail.com>
Subject: Re: [PATCH net-next] selftests: net: fib_tests: preserve failures
 within route count groups
To: hangbin.liu@linux.dev
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, shuah@kernel.org, fmancera@suse.de, kuniyu@google.com
Content-Type: text/plain; charset="UTF-8"

Hi Hangbin and Ido,

You're right that a single check_rt_num() followed immediately by
log_test() works as intended. My concern is with the groups that
make several check_rt_num() calls before one log_test().

If the first count comparison fails, RET becomes 1. If the next
comparison succeeds, the current helper resets RET to 0 before
log_test() sees it. The group is then recorded as passing even
though one comparison printed a failure. The global ret can
remain 0 if the other groups pass.

The proposed change initializes RET once per independently logged
group and leaves it set on any failing comparison. I have verified
this behavior with synthetic count fixtures.

Ido, thanks for the guidance on testing and timing. I'll drop the
Fixes tags and run the full fib_tests.sh on both regular and debug
kernels before submitting v2, once net-next reopens and the
requested validation is complete.

Best regards,
Qipeng Ding
