Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232170;
	b=BthkFdAIyAkqtnFtQBZ7oXmKF5JqVjj4xKlUPm7OLYFL/WZXYYc/4ArgGyuDU6T8duIP
	 0WhOKoKx0oREPDjNKX6wcFHLDpxw3VI9PGTBvEX7JNb0ypZnjBDMdWSRX5mvyvoV6fHsq
	 d6L7tXpB402+7ZFZuUQ8u2FD2HFvlNTfuFX/hQjpoyj63/hdZOSM+UYv2XuYXfVh0zh0w
	 Dyj8vdtDnzfWIG4OHnpdj7wQz4+adDbrGEoZqTgmB9rmzUieU7psJKP2WmzRGfheD+51z
	 Tc4uCy4aNfYxaZW7JTIQSuJUrWYuQU2MvqQYuJ28n4jADtjLR2ATifMxAy4hAFBQlcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232170;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=POn+ff0Tjgafu9Oh650dVaXeS9p6DAS//2DVI9WogNk=;
	b=mAgWRFg0oSAw9e8R3K6gaLwJjNe0+F7EVqdujTyFgVtMcws3cqh6YIjslSzq2DHegZFX
	 b832fqD5qyEC15UhYnU4PhrQ08SZa3uC2i6NLVAh6uS+cSUVj7+pH4LoO/WmKNyIDlNzF
	 KAZlmSz8QQgtqGBsodIWF6IQFhfjnQBSNZcXlnsVIETJiVP35aV7Pj2qVWVi7m4gzsbZA
	 uRzYPbugPnQ+H58aqEoYMQRj9N2G9MRIBHp3NfrDHCC9N7mIIlOG6psdZDkwdQhYR9pO1
	 hWflfmhqxl5YWTTcQNFxcJE7pF8DsFlXD5T0CZjX4Ly3AN4RdbvxKHDz+PdtlmQT9tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PdL2Yqy2;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dg95hWko;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB7EB606A332
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 17:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB7EB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PdL2Yqy2;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dg95hWko
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796232168;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=POn+ff0Tjgafu9Oh650dVaXeS9p6DAS//2DVI9WogNk=;
	b=PdL2Yqy2OeuqT6hNEag5WyDK/HPh0hRGw+uTbl1clJxk/0CpqQZWw+S+sB2X9iTFriGrb3
	zvWxzFRTQG/N36tfqigPRu/bgAZn7rtUG0ppmVxrqzOY1e8JF5vFdeVbARzAszA3cj6RJU
	1PEp0K/uROWf/BR+wUN2etzC7scQQTc=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-624-bKGeZkVmOdOpN-aFyfAjuw-1; Wed, 2 Dec 2026 17:22:46 +0000
X-MC-Unique: bKGeZkVmOdOpN-aFyfAjuw-1
X-Mimecast-MFC-AGG-ID: bKGeZkVmOdOpN-aFyfAjuw_1796232165
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb8da397aaso368655e9.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 09:22:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796232165; x=1796836965; darn=vger.kernel.org;
        h=content-type:mime-version:user-agent:message-id:date:references
         :in-reply-to:subject:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=POn+ff0Tjgafu9Oh650dVaXeS9p6DAS//2DVI9WogNk=;
        b=dg95hWko7ZiE358QXa0Lji8MtnnTBoaUKeeIzWLVNwnbxwb8quUUF3VtpolPKscjCx
         nMY0oXBwMD8xmwjSUk2GRyCaROEs29F7dKVBmR4bRPLKUCfQ4VhDIRx5GyLSMlWgPuHI
         eGIwSQfuI3P2k8hynsee1EZ6DM+KNvy0Vb5MJk7/UQyCYPJhDd2GmvsGPdzZ9c83szOT
         MF3xg2FX08MDIpNDhvjI4DAsyIxLDvuENYEY/WxaGuwd0vRtgiKA5oLA1ruhjWHlgfpe
         15cgecyzsH5CeiVsTV1YisD8qWzj4wZKQAlumgIowi8pfrOGw7ik4UhwbDn3ehuNF7Ix
         bnVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232165; x=1796836965;
        h=content-type:mime-version:user-agent:message-id:date:references
         :in-reply-to:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=POn+ff0Tjgafu9Oh650dVaXeS9p6DAS//2DVI9WogNk=;
        b=CTBp8qnO5IP226yRv6eEvhum/ZifJmvuZy7kdQQ+4IQlaA8RR3KuJorurl3BnhNA38
         n89bIgL28ZSa81vXDbjitui0eZgn5A5ON0NsDRSrw44C0AuldA4C52urQyeu7vYMAIZD
         zZel3LmM7q6+G9fjzUIuBYwe/OGae6Nb1SF722NdVaT1dslC/mmd/ROWb/w1rjjBfCpw
         hVqSb1++A32lq1xICstHHGA8snieLDJkNRGgp6aX7CKebl2ikrWct9F7ZuQwdp4FIY80
         NhfmsoGrW+3NMcW054VY+Pf0vwsu/07FWQj5PYA/V1TdrD+DFkIoc/hxU0IgDFJPhOtb
         7Ftw==
X-Forwarded-Encrypted: i=1; AL+hErFlu53OdA0RG7ElixiJg2jErCxSj8Qrs1daRadYuDIyQFJLuSk4ALsa4CGJax/azJODENOSVXI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bCiumB9YdVMG1fXqSaEQJ3PjkaXCR9snBrzZADVAGGMScOXhL
	I+281FRzphm+ofh4QaK/Sv1IPXl6IOBuyd9VX4IDkTsbq09yi9Vnqa/oitrApmHeerxLQPxxxnF
	ipPgpPflxNhUOBZX48jBWuJtZVk7Fthu85reqpB03r0e4iDLJPiclFJKEIA==
X-Gm-Gg: AZFdTZeIeAnZPH+vyHrGsLmBXB8LEH2ZuvQneAfBdtXFGSKih/kho7nZyrUzqmoTtsM
	JSP0O8tgWvjxcLMBoU20+PtsnLKPWUVbkbWc2kvKz93U2EXIJEyx3ccZYjZA6maro+6oBpZPp50
	ONsz1wXHn0A66oZ6CbNpAG7eosIwi+Z65j/rlwgJ6wFDZCRlRcnAIt3x19OkUFVCF0j7io6OeqB
	zeXjUrjlYIPrsFoHfSwHsvXxk8a6EnkJdlffjpImkET6K6pKXKUxY66OYaY2+auL1uLtiTYf74B
	REuz57nmEp8J6LE4WQ9JUWi3YiJ1WA4Zmibm30j+rwYSxmg8uw4TYLA4j/M1g/ElK6Iq1GqxDS9
	hc7ohXSv6KAVELATqxjL82Zyc87GBV0nB/X6CPxGLWPjMs1EliPNm/vSeurU50dRhlzyfEg7vVX
	Fn5r0=
X-Received: by 2002:a05:600c:3b10:b0:4bb:db77:2a59 with SMTP id 5b1f17b1804b1-4bbdb7730a3mr32645675e9.14.1796232164782;
        Wed, 02 Dec 2026 09:22:44 -0800 (PST)
X-Received: by 2002:a05:600c:3b10:b0:4bb:db77:2a59 with SMTP id 5b1f17b1804b1-4bbdb7730a3mr32645175e9.14.1796232164403;
        Wed, 02 Dec 2026 09:22:44 -0800 (PST)
Received: from aconole-thinkpadt14gen4.rmtusnh.csb ([216.212.39.190])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00704ebsm1646865e9.13.2026.12.02.09.22.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:22:43 -0800 (PST)
From: Aaron Conole <aconole@redhat.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-trace-kernel@vger.kernel.org,  linux-kernel@vger.kernel.org,
  netdev@vger.kernel.org,  Steven Rostedt <rostedt@goodmis.org>,  Masami
 Hiramatsu <mhiramat@kernel.org>,  Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>,  Ilya Maximets <i.maximets@ovn.org>,
  Matthieu Baerts <matttbe@kernel.org>,  Eelco Chaudron
 <echaudro@redhat.com>,  dev@openvswitch.org,  Adrian Moreno
 <amorenoz@redhat.com>,  Antoine Tenart <atenart@kernel.org>,  Johannes
 Berg <johannes.berg@intel.com>
Subject: Re: [PATCH v8 3/4] net: dropreason: use new __print_sym() in tracing
In-Reply-To: <20261119155133.355849-9-johannes@sipsolutions.net> (Johannes
	Berg's message of "Thu, 19 Nov 2026 16:48:43 +0100")
References: <20261119155133.355849-6-johannes@sipsolutions.net>
	<20261119155133.355849-9-johannes@sipsolutions.net>
Date: Wed, 02 Dec 2026 12:22:40 -0500
Message-ID: <f7to6b3y4v3.fsf@aconole-thinkpadt14gen4.rmtusnh.csb>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Johannes Berg <johannes@sipsolutions.net> writes:

> From: Johannes Berg <johannes.berg@intel.com>
>
> The __print_symbolic() could only ever print the core
> drop reasons, since that's the way the infrastructure
> works. Now that we have __print_sym() with all the
> advantages mentioned in that commit, convert to that
> and get all the drop reasons from all subsystems. As
> we already have a list of them, that's really easy.
>
> This is a little bit of .text (~100 bytes in my build)
> and saves a lot of .data (~17k).
>
> Signed-off-by: Johannes Berg <johannes.berg@intel.com>
> ---

For the OVS testsuite part:

Reviewed-by: Aaron Conole <aconole@redhat.com>
