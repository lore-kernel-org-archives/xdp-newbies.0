Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796586384;
	b=xEG2uHL/pK7dwfO89BMA49gH7f2EnZ+bVpnCKA22uwwuq8rJ3t2ZrfuGxF90rADN2WYp
	 vfm9Dg0sHAa0cLDMN/d0HcPvg79DcPJ6CT9B3dRw5OJsYH4HunnPmWGh+H0AYMOvtvNrn
	 /PUD7Jv+dLgoRUHZTsnX/ruy1LU0DO2EpbeOhdkuzjjNLqoybjUdu/vzzsBPfoWSdu/zK
	 lYK26BcDaYeKAVx4FBwHsl7RTwg/4Ona71KLJ1pMg/6IMy1IEoZXXXe2evAMa3VR9atuz
	 4l3pxaWOr+iThFqzhdz02jV1GoSBENRNVq0UDXowubWbYX3WOIi465WN8BLKEuD6L1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=b3Y+wjihmI1heq2kLA1s4WYbuEXUjhVp8oCEPwch+i0=;
	b=yGIoZrVyp7h0rT0f/6tSvWoIdUQyFtl1/8umTf3OCS+4SZTx6HmjehURZkl+510PVbx6
	 X9v0M6u3hR9ANLn9lfcX9+R6Cj4Rf+DoDCBtcNbekl//7NpdHW00FHZ6eUvywSrYBTU3d
	 SFzcf5njLdDb4mYzKh4LFPA1eS6WgJRDDjp46p148T6wpjQle7PMGJjk86vfUV0CK04JM
	 /STHtcTcDw7kaa2wAfHqYiB6yajLD0F80HmI61Y1hHDFfbi27yzY9IDqeqhCT9cUhmThV
	 lrnWubTTtWwDXXkz41jZYAETAx46bXwbHGbApUrf12fDOFj1TKNT9bP4HQsRA3vMCoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFAeg18m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD852606A31F
	for <xdp-newbies@vger.kernel.org>; Sun,  6 Dec 2026 19:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD852606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFAeg18m
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c554563b826so144927666b.1
        for <xdp-newbies@vger.kernel.org>; Sun, 06 Dec 2026 11:46:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796586382; cv=none;
        d=google.com; s=arc-20260327;
        b=IZgBjPnaUjIePq/ONIdZFTjY1owfJWjYECVmwgJUskIeWRS8qxLpG7i3vfXRRQbnNN
         SRFKUWlWEgJgv8Zy/vewFlwS93q6U/uyREYv8/8nKXde4x0fNKS+/tcXKYlly4yfKvPu
         MSxXlMpkKNdZHGK4f4+dGLddUMKD7Bh98J5lzKbRYYUIIHvzMxUsCbKKlxYA2UHXMWmZ
         7O73cTKwr8dYihPrvNj35kmQYFbfveZPnLRtjLu+7v1xg607WLOpRxNNrV93fZtgF5g6
         ZavvcaPcVu4ftSZFZJgpZ3XPwv71WtHJ0otQkBjgJ/HESX6FA9VaaBTbe3Rxsibnny1h
         E0Ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:reply-to:mime-version
         :dkim-signature;
        bh=b3Y+wjihmI1heq2kLA1s4WYbuEXUjhVp8oCEPwch+i0=;
        fh=DUN1Hm6cbniazYSQ6JQseMm1ZkAk79xvEfw120o53cc=;
        b=LWJ+UUIQRuNF4D3/GCpJJ8TLsjcQk0LrXD6E83FUnmlbucKq7ctw7oEKcCu7BpZiho
         bwPyz4ELxb7fLo2rg3Yuaipa31KYEoIK2liXGwGvMnCjnt2Om4TyI9iQdb0Uc9i7NshI
         jO9udR2CcM12pjUe+DKHeqICeI344Zv8uXggYhFdIcjsPpFa0PA9nGtl7LxXtZH0LzQX
         6oBZWCh561PHcEfajrYfH+D93L1dkBbUt4Xe59pXSy9KLRVih2IFEDMCFNzr8isiM7EA
         EcscTs5JjMxavjZawONyFG59JJhzw9GSgNx/WKSHxjQPPgzfLR6r+lShkFm61vDupn8h
         oYkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796586382; x=1797191182; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:reply-to
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b3Y+wjihmI1heq2kLA1s4WYbuEXUjhVp8oCEPwch+i0=;
        b=KFAeg18m6pzGipPqOZCAzZbUF9FEvDnk61r7HDBMSHnRbTsiSFkChuKdKVVVUpkZGH
         BsT13RB5VHj/bjkgibdPxwFA8CEZnv6Gak9bh3z7d6pTuESKjpzcJMxcmeflhKKwRxiJ
         TvO0W2sA6fpahZSV9AbVxCLMDTO55rkwovpcUJUk7QisgbbASPEN8wkLy0z0e4RTCHbZ
         pTfK9vIKhzTrLPn5U1h/z2SWvmk8KsPAZ8kTOiBS/7Djn9+dBogcoZK+3Z/X3zDTTRCw
         aWf8jG7rD2CiDQner52E74IgHK0ERuqhtC4xSrz87D0LPDjlOhUQ/yqrD4h0PkwxYI/Y
         HNfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796586382; x=1797191182;
        h=content-type:cc:to:subject:message-id:date:from:reply-to
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b3Y+wjihmI1heq2kLA1s4WYbuEXUjhVp8oCEPwch+i0=;
        b=xc+wssvQIndslt8VPcjvDOVJvkm7l+Y5+HyOPemGQ4WbnYrWaMkCE3Hn5uELceXlnU
         x8A8oMBMOYIVZ0fIludihBKZOh4CPaGgUj4fTO2hy9izzTYHJt3FA2RQhnzIFpkGamG+
         yNT+4DgyoknC1d8L5vUET9D+SOeGlF8rfTSlmHnbX0l353lXlScLQxMTja9AbMgIdnzQ
         ZdWYETh708gyyTEfpWLxrvjbsK3DH8Yi097HxSvT5IswT7DpmxG4MKeOeKVqqW3kqwP2
         ZGO1uYWZshgqhES15jAS2ONgoIC/66ntCw8zVsL/dcfdN+an5i+tc77nui8Mvgv2ZsHI
         1PrQ==
X-Gm-Message-State: APuU4Z+gaHyvTgNpfPzEJiegTFuTm0ncLkUn2UTnIxplh7Hwzn7Fha1y
	nOxlfhoKnHeITppFPTKfpTEWE8CtYjyD1kIy/oeT2V3g+Sbp8VRkCXiGatOak/GDmEODAZx1y/B
	Q/hKit5g/dBIhmLrxC3ZaInnckX/aejH9seug3WY=
X-Gm-Gg: AZFdTZc9oETE1w/6/tQGwKxqsbHxvYlBx677m/USMEoOotFvGI55juhavEViGv02cud
	1FTt6SnigjhZbEYbqMhNG/rzD6driqOlTN9lnW2t1Gg74AopBSetTLxuTY14Hc2DApZ0oT6ix2+
	Bdj8xPPULET9RhzPI9ODCGYe6Wkhy0pldxON4Ctr5+vvc9Jid7WNwGoY7pKXUf02/OjczAEtl89
	xH1lo+unUo8YTr7rZzvlFg9T6guCWtQpFvEI/IZQYFp6T3NfYzSOO7lQ4Nqx74GT65PWysJEokU
	IaNZfzDVKhgerrBXIBy+rJQxcFu1CHKukZFviPfE8xfykH5hW5d7eLi3VkTMcEruAnmoB8NkDMC
	5DkuZ0oUJ0vaXQSCRgR3umwelEiOEtGEUzqo+AZMn
X-Received: by 2002:a17:906:9c8c:b0:c46:9711:e30e with SMTP id
 a640c23a62f3a-c524910e5c9mr967799066b.29.1796586382064; Sun, 06 Dec 2026
 11:46:22 -0800 (PST)
X-Mailing-List: xdp-newbies@vger.kernel.org
List-Id: <xdp-newbies.vger.kernel.org>
List-Post: <mailto:xdp-newbies@vger.kernel.org>
List-Help: <mailto:xdp-newbies+help@vger.kernel.org>
List-Subscribe: <mailto:xdp-newbies+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:xdp-newbies+unsubscribe@vger.kernel.org>
List-Owner: <mailto:xdp-newbies+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Reply-To: allfoxwy@gmail.com
From: allfox wy <allfoxwy@gmail.com>
Date: Mon, 7 Dec 2026 03:46:10 +0800
X-Gm-Features: Aa3M54pNOLFGQFdLx-2vOruap546M2vbxBjNapfvDxTs8nLMKi9YElxPZ9MEGWE
Message-ID: <CAPH4NY2Ya8X3dLiaQwRp2XYntAjXnDPzjCvLMqK03DDg9BE-4Q@mail.gmail.com>
Subject: Re: Digest of xdp-newbies@vger.kernel.org issue 63 (205)
To: xdp-newbies@vger.kernel.org
Cc: pcolladosoto@gmx.com
Content-Type: text/plain; charset="UTF-8"

> So... putting it all together the problem is the check
>   if (tot_len < sizeof(*iph) || tot_len > 1500)
> that's throwing it all into disarray... One thing you can do is drop the `tot_len < sizeof(*iph)`
> check which might just be okay depending on your use case. If not, you can try to add the
> assembly check for that condition by hand to circumvent the LLVM optimiser or maybe someone else
> has a better idea for dealing with all this.

Thank you for this detailed explanation!
I need some time to read and learn. But now I feel I got a direction to dig.
