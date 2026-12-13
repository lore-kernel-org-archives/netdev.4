Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161839;
	b=qecYFwMUAXAhpUiNebWWCuqnLt3xvcr/lsdwN3KLyn6tqM9eZ2Xv4vfsU6X5gomMkyRx
	 TXl5BWZt09KcyA5nGq4AXlrrClIWrAjGcy2Uups3ltGniSQEGZx1GsomE7LUxlIhpHGNj
	 vA2q4mg0FZbtm7gpiH+AEL3aDjHxV74d467WvQjA9N77lIaX9wpd+VwsKZvHzIS0nAXk+
	 qf56T88T2aJA1v4BI9TA7jAk+26prEASFlAWy4zzqm28Wi+IAEHEc9VUEUa4FJvd3JaPL
	 tHFWXaRp+9YurQ9pv+0TWtNOUK8Fnne6qS3Dp91Wgau0dujdGjKwXzePU+gJLf46OVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Bi9hsfWswbzqIrf7hvtvqB/rHauDCS6iGhkOLb3JRWQ=;
	b=Raap36hKlaYRvv8VCGWEZ980gRyIIHIsTSG1fTh6tYJC9zwEbnPM9ID0RJBSIQxYbGEa
	 v7ubWtGX7x7vqP59/AT73mVhunJxdwLCLucp0iNK+DAINeT+v87pENvkn2JmZm20AeKBM
	 YjZHAy/+g5HMOmCOkHKMe1EXHOzexkyxEnykMZpCAJkePtcPB2zoaDU6e1/p1Xv3m8EtX
	 WgGoJAXa5nYhvCCwyVkIZ5cfNHqexENlcKqyjl1736f4hOPkrWE+wpbdb1h392BirpkBD
	 +W22rpErQgcTiCCmSjih8U3eK0e9/jj9luesi4FZChJKn4yy7i9yeZfqUPz6eyGFIFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Htxcbtmo;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07474606A327
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 11:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07474606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Htxcbtmo
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1803412f8f.3
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 03:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161837; x=1797766637; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Bi9hsfWswbzqIrf7hvtvqB/rHauDCS6iGhkOLb3JRWQ=;
        b=Htxcbtmo1FKJXVFEvA/RUyjffSV0WSCAaBdRlTlh2cux8E50bAhK9KDwKCQBhaTotq
         0Hxha51l0JueVemFNVPeYYsD7w+Sb3AUt/Q6n7s83+AUVuV44SriSR4zaiamy90JzUDT
         O5Z2cOqvQNpF4cmL+8h7i3B9AFTAxtlXOw0TKmqdQFglxUzGvi1VXwJyIPv6cX2c3u7T
         EztvSYbj/Vjk2xC1bhdE8J6lEwMztdaZJ2RWT9QWpknotjF1Ap5yCDIMX01ukTKva/o7
         oSIjA+8oQdgMTBLCkskjWt7YRkNIbc1B5t6clpc4ojcm1rQfNlWKYssKJSdOUN4S8IFI
         Uuew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161837; x=1797766637;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bi9hsfWswbzqIrf7hvtvqB/rHauDCS6iGhkOLb3JRWQ=;
        b=tATIuPmoScbA5+6Rd8X1jVaad4js7FgL/EV4Di73eeASvcnTyKiCTtJ6GvpA694ja2
         GdsNxohOrRrkemvxogzCmdjGVTkRHW3snoyi9Sa9lFwmaNvqi4blo27wpXDG1h8O+UFA
         8/eTnkYsoWHvOw083P8Ds7zbHSmkRhSW3o2icHB7dMw70r0UwDUBce+SmtE+jsv4lJik
         rlE6fuEYCFSTM6EvlaDm90ApUqoDao2Y0bT+lBxEtQ61vj9rRp4ySPHOWccOheJnNepk
         RvvCdHov73mxJrSwDeZCtVN2CgheZhNJGBzKptoP2Vf/G075OQ4E7tyA7TQFCQ8jRXFu
         8JUQ==
X-Gm-Message-State: AB4q+uFMeJ5fdvHNDmdQS9Ot7T+QgNZU7EtrnihybswMCsbE+VDk2gIT
	ZF5YJgGlvnoqS6Rdz5AsVzLowrLKtVFY7H+8iWXzhi+OFh7t6yrE8oTz
X-Gm-Gg: AZFdTZcmQaRFTFWSSZMiivfo1AAQd+6lK6FYIXDp1U2Zzr+hLFXwmrLmI5S3rdGMx9V
	4eN7YA95vDtLut1XgUOQm7fphyuHIk4P0vrrGqSOYjiDWsT2pK9+3DJzqdGgnfMvgJlR624qznd
	tjNnmuElgn3lhKuZIlw8f07GMw+HmS/WzK6HMYVQ4N4XjoEvtmDprzttHiQEoJppItAxycLZWU8
	vZehP1+0Zx4sDalnAAy6NXjinOstBjcB/faX97WS9KsjHiW5+ojHR0Goj/hshpTpMTHImYuMoXO
	lG7P65SRj1I3ycfDbFK0VmvN+N0/4u7yWhq/EFVDKzQs3s3PWgG/O3YEkeH52Xys69TUHxePrP5
	cOYa/VeTDdannuBjbJksff+p464ctLg4wSlcKn7NIjl2nuVHIIIwwZ/rOzeuC/x5YhsIF69s+tY
	dBO5ydQCmGL29Hgvd7LJBUR7cE5TJ3Nx0n6AXJ9FuOJya8SyN9JWE42JUWWtcno7LT+lTfOZ8G3
	Q1Iod2UKFfE04J/lqQEOYrjYvegcVqzoOXJzX9ZzCcaC9HzNdQhXIYRg4XFLeqYmzlxPYlwYITj
	CyWlCzsPeW3BZmXnV0DfvDOMj0WKtm5jUGJoFlnj5HQcusjfwUZcrxtJMO0KahuMYw==
X-Received: by 2002:a5d:5886:0:b0:48d:db77:d124 with SMTP id ffacd0b85a97d-4e55710067amr5303313f8f.6.1797161837422;
        Sun, 13 Dec 2026 03:37:17 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d6439a1sm3590809f8f.54.2026.12.13.03.37.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:37:17 -0800 (PST)
Date: Sun, 13 Dec 2026 11:37:16 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Simon Schippers <simon.schippers@tu-dortmund.de>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org,
 akpm@linux-foundation.org, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 j.koeppeler@tu-berlin.de,
 wang.zhan@official-ui-1649037318.cn-north-1.elb.amazonaws.com.cn,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 bpf@vger.kernel.org
Subject: Re: [PATCH net-next v9 4/4] veth: implement Byte Queue Limits (BQL)
 for latency reduction
Message-ID: <20261213113716.51f50737@pumpkin>
In-Reply-To: <20261213103051.48342-5-simon.schippers@tu-dortmund.de>
References: <20261213103051.48342-1-simon.schippers@tu-dortmund.de>
	<20261213103051.48342-5-simon.schippers@tu-dortmund.de>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 13 Dec 2026 11:30:51 +0100
Simon Schippers <simon.schippers@tu-dortmund.de> wrote:

> +				netdev_tx_completed_queue_batched(peer_txq,
> +								  1, 1);

With the current rules there is no need for that line break.

David
