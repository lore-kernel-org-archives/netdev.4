Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709882;
	b=yPOrMsfCWfioTfAk3f1ib2Jl9YlHRQ1M76oqtnQeYszszpkcVUVTc3SsS8h5uCptfebD
	 CQftyy6ylgIJZ4dkc8s+FpfMSwyyVtxSMXaoGes1yvNosgoqQy4Wze9Qc0vgP5N5OkJOe
	 g3QQItIjGnAayC60osJzysRBHZ/j8rKzK5Yhba5pVUnoMb2P6Hd7HHPjMHrSwgSfUQ9iZ
	 RG5mTSGBScFuO4LxwTvDC7SreBg3MsKE7vZMOaDLjAEAmqrcd2LFAXwyaM90IZz1Qyvbp
	 ZqDw6bZ1sjmeELX5QZhc9escaC4dYJVdXsvhaMmUehggvvuUMtflUxaTFmLAzek7aDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xdn9XhL5Ycm1bjs1HMxmu71+EZTO9qlm1e/1VsK79Cg=;
	b=kiKebFRXtg1UTynHjJiZ6TumCU43Ba0OzKl7lvSGMUtvSlhjUjIHDPb7+XdvItX3z31m
	 ZOW4NGJFXmENDLjjGU4pAcX8m5+bVJqBRwZPc7mbGlDDmbxgbhJFSNECMzfr9J/rnqH1s
	 D9lrI3hirsVePogefWvTZS3vxOe44F3cz6nDhThCc2Zonh/u+1IRMDBIsR2/Asg1k3ETb
	 9XT7Uaz5VezVZCgWrXZEW8diuEOPWEIZlY78OkhWckEOSfReEiE+kWskCom85ttmUVVKp
	 79B84FqziyjEDrgU03Mznk3YpH/TowhusUCJQz6T4CQblReorcuHrY+A0HkxetxLLZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=MKbBW6oR;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4247F606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4247F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=MKbBW6oR
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so64953205e9.2
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 01:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798709880; x=1799314680; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xdn9XhL5Ycm1bjs1HMxmu71+EZTO9qlm1e/1VsK79Cg=;
        b=MKbBW6oRnlEY2aWEhJVny2Wy8KQIppiCGdr9wmRQRxuvISAeWqkXKcYeNQfEgaUGvI
         5Z8LL4ljXzbVKJsFZWRM/X+qLJvOeGxpxhrBotanwSQ3lY1fROgsKn8eQs7swv8KofHy
         GrK4fUie2fanC//6R2M0SE05XU6JJJdJk40q01CpIgsPY+M0NTsI8KNhfhq71Gosb3C7
         I/FAnI8tS0FBbWRlbAk9UleNjSSuyQEzWXg3onfhuibtpFAhDu2wBxj0CRHbK7ZJjpz2
         XWtuY8VgShp5n7e9c7Py+MLjgrfSwOLukmgQAryslUpjy3fgbm995jRLPqyL/Cy89nwb
         sQ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709880; x=1799314680;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xdn9XhL5Ycm1bjs1HMxmu71+EZTO9qlm1e/1VsK79Cg=;
        b=aUeaNMNljUW5iyZhaB2CjkyuioY1BMjUcPUJipAjTuS/7dqJwU0lyLs9slO2aAE+Tf
         oRV1nK3eZr01nJqE9KhhutoB75Ky82MHhjKDfqXiaPpK32g1O4WOHIeksA0Kjro4wKbv
         jDeeLlQkuAeg5TfyZA8HoLkgnvBibca/iOKac4pnQhPH0Ij2uywbRt/V+YmPeuPl4Zkb
         yZJlWmHVR7a8pjNvdAdKC7SqmZ4eYvwa0YI4wuQU8tmCYJE0mm2nPZ32Z/PXsLQh1/2W
         Ovv8cE+DVzNyn8B8qvmqCSmnbjueUvuF9l4QTPaAmr+dYwbj/GtjgAJLW/8YVZZ/OFBU
         CEDg==
X-Forwarded-Encrypted: i=1; AL+hErFaSOMCq57wJfDyGC36aA6rEy8P7rNUyWgOB8akbO0S7mNeLGdrkXk5yDYqOw+Vs8mt0+XSBQw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFiyLpbK4/BmOTZp/RC+enoKi1/hnJ1f2D+LwhQQbXCPzp933e
	CtUtnAPZQfjo/SqKKFzPSyFgkQcVwkJOozM622CJFahyzT2O2pmixyG9lST5MgpQTvg=
X-Gm-Gg: AZFdTZc9QZE0juNNkYm5CzNvajnt5TkLDeXw5NLhK4B7+/P5LSjmy0cYvWXYPixmYJs
	zM4awITwTrSVOgC5jWx8m1WWzFoUtTJJYlrFi5mweWglw1qPzNVs92Yj8P8ubLDusKYXsN7aS/Y
	+hkSLrLd/aWahcQMOoU7q+Ld7kp6KySyXDgSDaNYd1iqV11Ha2CnN0vZgPTFGnDCdlJcmTNPMSs
	vZ+qtWOvIJ4QFsXevz1ef1Tf7XrGZSlQpQjefQ/eIV73bNMxF1KqxlKywaN0xP46v0nFcq3OcWR
	2WdqdAUeKPLJAjkjbcgYd9igCKaCN3EQAVn0G3FZJhSmxQ2udIYLHAvtb27n5XZpG4r0kktU3hI
	jPeUowBXcRgOe6nf8gXM+667t8qeILdRULVPmPAHGIcS1XXRTCmsDFVIvmu8n6p/lYArFSbbNj9
	SDa3cFMqGX8nPPVfvffP01R/3mx7u5i8eBV1e/1Jdm5NDiYIkPSoQEXmpwnGffsK/Z2HJuqi/qS
	28xXu9hjYn4kDDZ6Kmt4XW4SlQ5OyH1vO0srDJ57etMQXnR9F3qseKCTLZ7JAOk7LjA9z3Jg9s5
	yhR9gv+WZDiWLUYMtH6sghOwbKwfnVy5IlLgugwI
X-Received: by 2002:a05:600c:45d3:b0:4bf:47a0:a107 with SMTP id 5b1f17b1804b1-4bf47a0a21emr31132625e9.9.1798709880596;
        Thu, 31 Dec 2026 01:38:00 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm940016025e9.5.2026.12.31.01.37.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:37:59 -0800 (PST)
Date: Thu, 31 Dec 2026 12:37:56 +0300
From: Dan Carpenter <dan@pereq.eu>
To: netdev-bot+sinfo@kernel.org
Cc: Joshua Hay <joshua.a.hay@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Emil Tantilov <emil.s.tantilov@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Tatyana Nikolova <tatyana.e.nikolova@intel.com>,
	Madhu Chittim <madhu.chittim@intel.com>,
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Subject: Re: [PATCH net] idpf: fix NULL dereference in
 idpf_idc_vdev_mtu_event()
Message-ID: <azYidIa7PWFY7w0F@stanley.mountain>
References: <azYhcfY6DUqgFQ3l@stanley.mountain>
 <179870977783.3287.15945988212033518109@kernel.org>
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
In-Reply-To: <179870977783.3287.15945988212033518109@kernel.org>

These are some Smatch fixes.  But AI wrote the patch, I only reviewed them.
Not reproduced.

regards,
dan carpenter

